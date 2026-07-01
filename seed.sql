-- Seed Data for mARK Platform

-- Current User (Retailer)
INSERT INTO public.users (id, role, business_name, owner_name, phone, email, address, trust_score, is_verified, cipc_registered)
VALUES ('ab71f170-ebae-4035-a58a-09a25252fae4', 'retailer', 'Lerato''s Spaza', 'Lerato Molefe', '+27 78 123 4567', 'lerato@mark.co.za', '42 Main Road, Soshanguve Block H', 85, true, true);

-- Suppliers
INSERT INTO public.users (id, role, business_name, owner_name, phone, email, address, trust_score, is_verified, cipc_registered)
VALUES ('9ae65445-6c54-4b5b-b9ea-159114a0e624', 'supplier', 'Tshwane Cash & Carry', 'Johannes Mokoena', '+27 12 345 6789', 'info@tshwanecnc.co.za', '123 Madiba St, Soshanguve Block H', 92, true, true);
INSERT INTO public.users (id, role, business_name, owner_name, phone, email, address, trust_score, is_verified, cipc_registered)
VALUES ('da467645-6fa3-427c-9ca7-a7c2130a1cfd', 'supplier', 'Mabopane Wholesale Hub', 'Thandi Nkosi', '+27 12 456 7890', 'orders@mabopanewh.co.za', '45 Market Avenue, Mabopane', 88, true, true);
INSERT INTO public.users (id, role, business_name, owner_name, phone, email, address, trust_score, is_verified, cipc_registered)
VALUES ('859792c4-2013-406e-bad4-8981ac28d6f2', 'supplier', 'GaRankuwa Fresh Depot', 'Sipho Dlamini', '+27 12 567 8901', 'supply@garankuwafresh.co.za', '78 Industrial Rd, Ga-Rankuwa', 95, true, true);
INSERT INTO public.users (id, role, business_name, owner_name, phone, email, address, trust_score, is_verified, cipc_registered)
VALUES ('d08b171f-1557-406b-850b-e2c82be11b8d', 'supplier', 'Pretoria North Distributors', 'Ahmed Hassan', '+27 12 678 9012', 'sales@ptanorth.co.za', '200 Boom St, Pretoria North', 82, true, true);
INSERT INTO public.users (id, role, business_name, owner_name, phone, email, address, trust_score, is_verified, cipc_registered)
VALUES ('634c9a0e-0d73-412a-8420-c58ab4eb96e0', 'supplier', 'Atteridgeville Supply Co.', 'Nomsa Mahlangu', '+27 12 789 0123', 'nomsa@attsupply.co.za', '12 Church St, Atteridgeville', 79, true, false);
INSERT INTO public.users (id, role, business_name, owner_name, phone, email, address, trust_score, is_verified, cipc_registered)
VALUES ('65f0c19a-ea30-450b-a80a-24ee1a48c372', 'supplier', 'Mamelodi Mega Wholesale', 'David Mokgope', '+27 12 890 1234', 'info@mamelodiMW.co.za', '56 Tsamaya Rd, Mamelodi West', 90, true, true);
INSERT INTO public.users (id, role, business_name, owner_name, phone, email, address, trust_score, is_verified, cipc_registered)
VALUES ('e9a4ec8c-1f68-421f-8147-03f20f46e198', 'supplier', 'Winterveld Trading Post', 'Grace Mofokeng', '+27 12 901 2345', 'trading@winterveld.co.za', '89 Main Road, Winterveld', 75, false, false);
INSERT INTO public.users (id, role, business_name, owner_name, phone, email, address, trust_score, is_verified, cipc_registered)
VALUES ('b8afbc9b-1a03-43c5-8c5f-05980575648c', 'supplier', 'Centurion Fresh Market', 'Pieter van der Merwe', '+27 12 012 3456', 'orders@centfresh.co.za', '334 End St, Centurion', 97, true, true);

-- Products
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('08fb48a7-ecf6-4233-83b3-6412e45d9c72', 'Albany Superior White Bread', 'staples', 'loaf', '🍞');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('e8ea8f10-38d3-4657-b05f-8425ca338bb8', 'Sasko Premium Maize Meal 2.5kg', 'staples', 'bag', '🌽');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('84e4517e-1521-49f9-ab98-6720354086ff', 'White Star Super Maize 5kg', 'staples', 'bag', '🌽');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('cf968781-38c6-4802-9550-1a4249aa3482', 'Tastic Rice 2kg', 'staples', 'bag', '🍚');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('c8435f38-1a4d-440d-be20-765afe42d105', 'Sunfoil Cooking Oil 750ml', 'staples', 'bottle', '🫗');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('ae542609-5f53-4d0d-a3ad-c445962cc045', 'Selati White Sugar 2.5kg', 'staples', 'bag', '🧂');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('645c77cd-996e-4450-819a-4b1928d3c8a6', 'Lucky Star Pilchards 400g', 'staples', 'can', '🐟');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('3405824c-8dc6-464d-9d91-38adac82f956', 'Iwisa Maize Meal 10kg', 'staples', 'bag', '🌽');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('df243c6c-b69f-4d74-a2cc-6fb18a8b487c', 'Coca-Cola 2L', 'beverages', 'bottle', '🥤');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('0295105a-a233-4045-853e-cde66c337046', 'Fanta Orange 2L', 'beverages', 'bottle', '🍊');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('83bbdbbc-3b39-4221-8fc5-e9e18c43ae42', 'Stoney Ginger Beer 2L', 'beverages', 'bottle', '🍺');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('82b0ad40-8ea2-4d06-b55c-cf6ebe985d19', 'Jive Cool Drink 1.5L', 'beverages', 'bottle', '🧃');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('24a0b9f8-a120-4dea-bbde-94cb7ab84357', 'Appletiser 330ml', 'beverages', 'can', '🍎');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('9828323d-5016-4f7f-bcac-7c543c42e2d3', 'Rooibos Tea Bags (40s)', 'beverages', 'box', '🍵');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('8996f56b-409b-4ab5-99f8-c13c9ab32597', 'Ricoffy 250g', 'beverages', 'jar', '☕');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('8c6fd8b4-7bb0-42b8-aefa-fdb7515db08e', 'Simba Chips (All Gold Tomato) 125g', 'snacks', 'bag', '🥔');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('08452734-1f3e-4f6a-a570-b4d7f06aced8', 'NikNaks Cheese 135g', 'snacks', 'bag', '🧀');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('664208fd-a5c8-4e24-92b9-9f91362efc72', 'Bakers Tennis Biscuits 200g', 'snacks', 'pack', '🍪');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('00133f50-dcd5-43d6-a221-f5dedfb490e7', 'Lays Salt & Vinegar 120g', 'snacks', 'bag', '🥔');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('076ba60f-3e6a-4ddc-b739-a5de92bcbccf', 'Bar One 55g', 'snacks', 'each', '🍫');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('396b6f65-8931-4aad-9a32-f86c501c405b', 'Ghost Pops 100g', 'snacks', 'bag', '👻');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('45f8e92e-0ba1-48eb-b5f7-fed67b170677', 'Clover Fresh Milk 2L', 'dairy', 'bottle', '🥛');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('40193205-af67-42a1-b557-175fdc10c731', 'Clover Full Cream 1L', 'dairy', 'carton', '🥛');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('5670fc30-0143-4dac-a448-b51b511a74ea', 'Danone Yoghurt 1kg', 'dairy', 'tub', '🫙');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('d6792af3-dafd-468e-b4f7-0a9ee081ea9f', 'Rainbow Chicken Eggs (6)', 'dairy', 'tray', '🥚');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('97c0a995-106a-4937-ac76-b2702ac5b9fd', 'Sunlight Dishwashing Liquid 750ml', 'household', 'bottle', '🧴');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('ee8245ef-b84c-4fe2-8f25-2256723f3d25', 'Handy Andy Green 750ml', 'household', 'bottle', '🧹');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('e3bc4bdb-e663-4358-b379-475e8f8e878a', 'Domestos Bleach 750ml', 'household', 'bottle', '🧪');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('7fd70b6e-c048-4d46-a529-0315c1b25d85', 'Sta-Soft Fabric Softener 1L', 'household', 'bottle', '🌸');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('6f819bf0-57d7-440c-ba47-b3bd203bb52e', 'Surf Washing Powder 2kg', 'household', 'box', '🧺');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('7ae3ace1-666b-4081-98f1-57d61516663e', 'Vaseline Body Lotion 400ml', 'personal', 'bottle', '🧴');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('24dadbb5-2f27-4153-8ebe-6c122223c950', 'Colgate Toothpaste 100ml', 'personal', 'tube', '🦷');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('9f7db2a2-5633-4f99-89a7-b45b79b6f804', 'Lifebuoy Soap 175g', 'personal', 'bar', '🧼');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('118749f9-790a-45ac-b804-b57f89f1dc49', 'Vodacom Airtime R10', 'airtime', 'voucher', '📱');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('4a56c3bd-1071-407b-b3ec-a8d84b2bc577', 'MTN Airtime R29', 'airtime', 'voucher', '📱');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('31aff7d4-4f57-494b-b479-7fe38b0f37a9', 'Cell C Data Bundle 1GB', 'airtime', 'voucher', '📶');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('648d5525-2a0f-45f9-a277-1a0b040d9453', 'Telkom Data 500MB', 'airtime', 'voucher', '📶');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('71f7262f-eb4b-43ab-b06c-b04108bc9334', 'Blue Ribbon Brown Bread', 'bakery', 'loaf', '🍞');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('30e061ab-30f4-4307-963e-df211e458b7a', 'Sasko Vetkoek Mix 1kg', 'bakery', 'bag', '🫓');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('ff0536e4-1a1a-4b20-b949-0233079a8e07', 'Jeyes Fluid 500ml', 'cleaning', 'bottle', '🧴');
INSERT INTO public.products (id, name, category, unit, image_url)
VALUES ('384624bd-ebe0-4344-b513-e07a2d9e6eec', 'Doom Insect Spray 300ml', 'cleaning', 'can', '🪲');

