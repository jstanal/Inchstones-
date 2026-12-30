const createClient = window.supabase?.createClient;
const url = window.INCHSTONES_SUPABASE_URL;
const key = window.INCHSTONES_SUPABASE_PUBLISHABLE_KEY;
const configured = typeof createClient === 'function' && !!url && !!key && !key.includes('PASTE_');
export const supabase = configured ? createClient(url, key, {
  auth: { persistSession: true, autoRefreshToken: true, detectSessionInUrl: false, flowType: 'pkce' },
  global: { headers: { 'X-Client-Info': 'inchstones-staging-poc/1.0' } }
}) : null;
function client(){
  if(typeof createClient!=='function') throw new Error('Supabase client library did not load. Check the network connection and reload.');
  if(!supabase) throw new Error('Add the staging publishable key to config.js before signing in. Do not use a secret or service_role key.');
  return supabase;
}
export async function currentSession(){const {data,error}=await client().auth.getSession();if(error)throw error;return data.session;}
export async function signIn(email,password){const {data,error}=await client().auth.signInWithPassword({email,password});if(error)throw error;return data.session;}
export async function signOut(){const {error}=await client().auth.signOut();if(error)throw error;}
export async function insertRow(table,row){const {data,error}=await client().from(table).insert(row).select('*').single();if(error)throw error;return data;}
export async function updateRow(table,id,patch){const {data,error}=await client().from(table).update(patch).eq('id',id).select('*').single();if(error)throw error;return data;}
export async function fetchRows(table,workspaceId,order='created_at'){let q=client().from(table).select('*').eq('workspace_id',workspaceId);if(order)q=q.order(order,{ascending:false});const {data,error}=await q.limit(2000);if(error)throw new Error(`${table}: ${error.message}`);return data||[];}
