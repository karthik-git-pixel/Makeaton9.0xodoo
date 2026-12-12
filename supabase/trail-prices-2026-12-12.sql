-- Run once in the Supabase SQL Editor for an existing Sparkle Shop.
-- Only future purchases use these prices. Ownership and past charges stay intact.
update public.shop_items
set price = case id
  when 'rainbow' then 12000
  when 'blaze' then 35000
end
where slot = 'trail' and id in ('rainbow', 'blaze')
returning id, price;
