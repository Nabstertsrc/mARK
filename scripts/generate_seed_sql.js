import fs from 'fs';
import { randomUUID } from 'crypto';
import { suppliers } from '../js/data/mock-suppliers.js';
import { products } from '../js/data/mock-products.js';

let sql = `-- Seed Data for mARK Platform\n\n`;

// Generate predictable UUIDs for linking if needed, but random is fine for this
const userId = randomUUID();
sql += `-- Current User (Retailer)\n`;
sql += `INSERT INTO public.users (id, role, business_name, owner_name, phone, email, address, trust_score, is_verified, cipc_registered)\n`;
sql += `VALUES ('${userId}', 'retailer', 'Lerato''s Spaza', 'Lerato Molefe', '+27 78 123 4567', 'lerato@mark.co.za', '42 Main Road, Soshanguve Block H', 85, true, true);\n\n`;

sql += `-- Suppliers\n`;
for (const sup of suppliers) {
  const supId = randomUUID();
  sql += `INSERT INTO public.users (id, role, business_name, owner_name, phone, email, address, trust_score, is_verified, cipc_registered)\n`;
  sql += `VALUES ('${supId}', 'supplier', '${sup.businessName.replace(/'/g, "''")}', '${sup.ownerName.replace(/'/g, "''")}', '${sup.phone}', '${sup.email}', '${sup.address.replace(/'/g, "''")}', ${sup.trustScore}, ${sup.isVerified}, ${sup.cipcRegistered});\n`;
}
sql += '\n';

sql += `-- Products\n`;
for (const prod of products) {
  const prodId = randomUUID();
  sql += `INSERT INTO public.products (id, name, category, unit, image_url)\n`;
  sql += `VALUES ('${prodId}', '${prod.name.replace(/'/g, "''")}', '${prod.category}', '${prod.unit || 'each'}', '${prod.image}');\n`;
}
sql += '\n';

fs.writeFileSync('seed.sql', sql);
console.log('Successfully generated seed.sql');
