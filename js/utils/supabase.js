import { createClient } from '@supabase/supabase-js';

const supabaseUrl = typeof process !== 'undefined' && process.env?.VITE_SUPABASE_URL 
  ? process.env.VITE_SUPABASE_URL 
  : (typeof import.meta !== 'undefined' && import.meta.env?.VITE_SUPABASE_URL || '');

const supabaseAnonKey = typeof process !== 'undefined' && process.env?.VITE_SUPABASE_ANON_KEY 
  ? process.env.VITE_SUPABASE_ANON_KEY 
  : (typeof import.meta !== 'undefined' && import.meta.env?.VITE_SUPABASE_ANON_KEY || '');

if (!supabaseUrl || !supabaseAnonKey) {
  console.warn('Supabase URL and Anon Key are missing.');
}

export const supabase = createClient(supabaseUrl || 'https://placeholder.supabase.co', supabaseAnonKey || 'placeholder');
