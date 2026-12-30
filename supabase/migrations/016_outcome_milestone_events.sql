-- Inchstones staging migration 016: append-only milestone event history
-- Apply once in STAGING after migration 015. Do not run in production.

begin;

create table if not exists public.outcome_milestone_events (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references public.workspaces(id) on delete restrict,
  participant_id uuid not null references public.participants(id) on delete restrict,
  outcome_id uuid not null references public.desired_outcomes(id) on delete restrict,
  milestone_id uuid not null references public.outcome_milestones(id) on delete restrict,
  event_type text not null check (event_type in ('achieved','reopened')),
  occurred_at timestamptz not null default now(),
  created_by uuid not null references auth.users(id) on delete restrict,
  created_at timestamptz not null default now()
);

create index if not exists outcome_milestone_events_scope_idx
  on public.outcome_milestone_events(workspace_id, participant_id, milestone_id, occurred_at desc);

create or replace function public.ix_validate_outcome_milestone_event()
returns trigger
language plpgsql
set search_path = pg_catalog, public
as $$
declare
  milestone_outcome uuid;
  outcome_workspace uuid;
  outcome_participant uuid;
begin
  select outcome_id into milestone_outcome
    from public.outcome_milestones where id = new.milestone_id;
  if milestone_outcome is distinct from new.outcome_id then
    raise exception 'Milestone must belong to the specified outcome';
  end if;

  select workspace_id, participant_id
    into outcome_workspace, outcome_participant
    from public.desired_outcomes where id = new.outcome_id;
  if outcome_workspace is distinct from new.workspace_id
     or outcome_participant is distinct from new.participant_id then
    raise exception 'Outcome must belong to the same workspace and participant';
  end if;
  return new;
end;
$$;

drop trigger if exists outcome_milestone_event_link_guard
  on public.outcome_milestone_events;
create trigger outcome_milestone_event_link_guard
before insert on public.outcome_milestone_events
for each row execute function public.ix_validate_outcome_milestone_event();

create or replace function public.ix_reject_milestone_event_mutation()
returns trigger
language plpgsql
set search_path = pg_catalog, public
as $$
begin
  raise exception 'Milestone events are append-only; record a new event instead';
end;
$$;

drop trigger if exists outcome_milestone_events_append_only
  on public.outcome_milestone_events;
create trigger outcome_milestone_events_append_only
before update or delete on public.outcome_milestone_events
for each row execute function public.ix_reject_milestone_event_mutation();

alter table public.outcome_milestone_events enable row level security;
alter table public.outcome_milestone_events force row level security;
revoke all on public.outcome_milestone_events from anon;
grant select, insert on public.outcome_milestone_events to authenticated;

drop policy if exists outcome_milestone_events_read on public.outcome_milestone_events;
create policy outcome_milestone_events_read
  on public.outcome_milestone_events for select to authenticated
  using (public.ix_can_access_participant(workspace_id, participant_id));

drop policy if exists outcome_milestone_events_insert on public.outcome_milestone_events;
create policy outcome_milestone_events_insert
  on public.outcome_milestone_events for insert to authenticated
  with check (
    created_by = auth.uid()
    and public.ix_can_edit_participant(workspace_id, participant_id)
  );

commit;
