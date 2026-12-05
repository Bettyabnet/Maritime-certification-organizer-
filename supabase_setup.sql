-- Maritime Certificate Manager: Supabase setup
-- Run this in Supabase Dashboard > SQL Editor > New query.
-- This creates one private administrator-owned document table and a private file bucket.

create extension if not exists pgcrypto;

create table if not exists public.documents (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  scope text not null check (scope in ('captain','crew','vessel')),
  category text not null,
  title text not null,
  document_number text,
  holder_name text not null,
  rank_or_type text,
  issuer text,
  issue_date date,
  expiry_date date,
  notes text,
  file_path text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.documents enable row level security;

drop policy if exists "Admin can view own documents" on public.documents;
create policy "Admin can view own documents"
on public.documents for select to authenticated
using (auth.uid() = owner_id);

drop policy if exists "Admin can insert own documents" on public.documents;
create policy "Admin can insert own documents"
on public.documents for insert to authenticated
with check (auth.uid() = owner_id);

drop policy if exists "Admin can update own documents" on public.documents;
create policy "Admin can update own documents"
on public.documents for update to authenticated
using (auth.uid() = owner_id)
with check (auth.uid() = owner_id);

drop policy if exists "Admin can delete own documents" on public.documents;
create policy "Admin can delete own documents"
on public.documents for delete to authenticated
using (auth.uid() = owner_id);

-- Private bucket: files are not publicly accessible.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('maritime-documents', 'maritime-documents', false, 15728640,
        array['application/pdf','image/jpeg','image/png'])
on conflict (id) do update set public = false, file_size_limit = 15728640,
  allowed_mime_types = array['application/pdf','image/jpeg','image/png'];

drop policy if exists "Admin can read own maritime files" on storage.objects;
create policy "Admin can read own maritime files"
on storage.objects for select to authenticated
using (bucket_id = 'maritime-documents' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "Admin can upload own maritime files" on storage.objects;
create policy "Admin can upload own maritime files"
on storage.objects for insert to authenticated
with check (bucket_id = 'maritime-documents' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "Admin can update own maritime files" on storage.objects;
create policy "Admin can update own maritime files"
on storage.objects for update to authenticated
using (bucket_id = 'maritime-documents' and (storage.foldername(name))[1] = auth.uid()::text)
with check (bucket_id = 'maritime-documents' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "Admin can delete own maritime files" on storage.objects;
create policy "Admin can delete own maritime files"
on storage.objects for delete to authenticated
using (bucket_id = 'maritime-documents' and (storage.foldername(name))[1] = auth.uid()::text);

-- No public signup is needed. Create the one administrator in Authentication > Users.
