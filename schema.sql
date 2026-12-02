-- Supabase starter schema. Review and adapt before production.
create type public.complaint_status as enum ('Pending','In Progress','Resolved');
create type public.complaint_priority as enum ('Low','Medium','High','Urgent');
create table public.complaints (
 id text primary key,
 reporter_id uuid references auth.users(id),
 full_name text not null,
 mobile text not null,
 hazard_type text not null,
 description text not null,
 state text not null,
 city text not null,
 area text,
 location_text text not null,
 latitude double precision,
 longitude double precision,
 photo_path text,
 priority public.complaint_priority not null default 'Medium',
 status public.complaint_status not null default 'Pending',
 admin_remarks text,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
alter table public.complaints enable row level security;

-- Authenticated citizens can create their own records only.
create policy "citizen insert own complaint" on public.complaints
 for insert to authenticated with check (reporter_id = auth.uid());

-- Citizens can read their own complaints; admins require a trusted role claim.
create policy "citizen read own complaint" on public.complaints
 for select to authenticated using (
 reporter_id = auth.uid() or (auth.jwt()->'app_metadata'->>'role') = 'admin'
);

-- Admin-only modifications; app_metadata must be assigned by a trusted server/admin,
-- never by the user-editable user_metadata field.
create policy "admin update complaints" on public.complaints
 for update to authenticated using ((auth.jwt()->'app_metadata'->>'role') = 'admin')
 with check ((auth.jwt()->'app_metadata'->>'role') = 'admin');

-- Configure a private Storage bucket named hazard-photos. Add policies that restrict
-- uploads to authenticated users and reads to the owner/admin. Do not make it public.
-- Anonymous public complaint creation/tracking requires a carefully designed server
-- endpoint or restricted RPC; do not expose personal fields through public SELECT.
