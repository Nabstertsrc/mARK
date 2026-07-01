import { createClient } from '@supabase/supabase-js';
import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

// Manually parse .env
const envContent = fs.readFileSync('c:\\Users\\Administrator\\Documents\\mARK\\.env', 'utf8');

const env = {};
envContent.split('\n').forEach(line => {
  const parts = line.split('=');
  if (parts.length >= 2) {
    env[parts[0].trim()] = parts.slice(1).join('=').trim();
  }
});

const supabaseUrl = env.VITE_SUPABASE_URL;
const supabaseAnonKey = env.VITE_SUPABASE_ANON_KEY;

const supabase = createClient(supabaseUrl, supabaseAnonKey);

async function test() {
  try {
    console.log('Testing signUp with a random gmail...');
    const randomEmail = `test-${Math.floor(Math.random() * 1000000)}@gmail.com`;
    const { data, error } = await supabase.auth.signUp({
      email: randomEmail,
      password: 'password123'
    });
    
    if (error) throw error;
    
    console.log('SignUp Success!');
    console.log('User ID:', data.user?.id);
    console.log('Session exists:', !!data.session);
    console.log('Session JWT:', data.session?.access_token ? 'Yes' : 'No');
  } catch (err) {
    console.error('Error during signUp:', err.message);
  }
}

test();
