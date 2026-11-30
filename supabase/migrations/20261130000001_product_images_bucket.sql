-- 제품 DB 관리: 제품 사진을 파일(PNG/JPG/WEBP/GIF)로 올릴 수 있도록 스토리지 버킷 생성
-- 공개 읽기(앰버서더 신청 화면에서 보임), 업로드/수정/삭제는 로그인한 관리자만
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('product-images', 'product-images', true, 5242880, array['image/png','image/jpeg','image/webp','image/gif'])
on conflict (id) do update set public = true, file_size_limit = excluded.file_size_limit, allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "product_images_admin_select" on storage.objects;
drop policy if exists "product_images_admin_insert" on storage.objects;
drop policy if exists "product_images_admin_update" on storage.objects;
drop policy if exists "product_images_admin_delete" on storage.objects;
create policy "product_images_admin_select" on storage.objects for select to authenticated using (bucket_id = 'product-images');
create policy "product_images_admin_insert" on storage.objects for insert to authenticated with check (bucket_id = 'product-images');
create policy "product_images_admin_update" on storage.objects for update to authenticated using (bucket_id = 'product-images') with check (bucket_id = 'product-images');
create policy "product_images_admin_delete" on storage.objects for delete to authenticated using (bucket_id = 'product-images');
