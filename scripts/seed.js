import { createClient } from '@supabase/supabase-js';
import { suppliers } from '../js/data/mock-suppliers.js';
import { products } from '../js/data/mock-products.js';

// Load variables from .env manually if running via node (Node 20+ has --env-file)
const SUPABASE_URL = process.env.VITE_SUPABASE_URL;
const SUPABASE_KEY = process.env.VITE_SUPABASE_ANON_KEY;

if (!SUPABASE_URL || !SUPABASE_KEY) {
  console.error("Missing Supabase credentials. Run with node --env-file=.env scripts/seed.js");
  process.exit(1);
}

const supabase = createClient(SUPABASE_URL, SUPABASE_KEY);

async function seed() {
  console.log("Starting Supabase Seed...");

  // 1. Seed Current User
  console.log("Seeding Current User (Retailer)...");
  const { error: userErr } = await supabase.from('users').upsert({
    id: '11111111-1111-1111-1111-111111111111', // Fixed UUID for mock current user
    role: 'retailer',
    business_name: "Lerato's Spaza",
    owner_name: 'Lerato Molefe',
    phone: '+27 78 123 4567',
    email: 'lerato@mark.co.za',
    address: '42 Main Road, Soshanguve Block H',
    trust_score: 85,
    is_verified: true,
    cipc_registered: true
  }, { onConflict: 'phone' });
  
  if (userErr) console.error("Error inserting user:", userErr.message);

  // 2. Seed Suppliers
  console.log("Seeding Suppliers...");
  for (const sup of suppliers) {
    const { error: supErr } = await supabase.from('users').upsert({
      id: sup.id.replace('sup-', '22222222-2222-2222-2222-2222222222').padEnd(36, '0'),
      role: 'supplier',
      business_name: sup.businessName,
      owner_name: sup.ownerName,
      phone: sup.phone,
      email: sup.email,
      address: sup.address,
      trust_score: sup.trustScore,
      is_verified: sup.isVerified,
      cipc_registered: sup.cipcRegistered
    }, { onConflict: 'phone' });

    if (supErr) console.error(`Error inserting supplier ${sup.businessName}:`, supErr.message);
  }

  // 3. Seed Products
  console.log("Seeding Products...");
  for (const prod of products) {
    const { error: prodErr } = await supabase.from('products').upsert({
      id: prod.id.replace('prod-', '33333333-3333-3333-3333-3333333333').padEnd(36, '0'),
      name: prod.name,
      category: prod.category,
      unit: prod.unit || 'each',
      image_url: prod.image
    }, { onConflict: 'id' });

    if (prodErr) console.error(`Error inserting product ${prod.name}:`, prodErr.message);
  }

  console.log("Seeding Complete!");
}

seed();
