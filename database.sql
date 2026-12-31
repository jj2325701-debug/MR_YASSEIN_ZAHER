-- انسخ الملف كله في Supabase > SQL Editor ثم Run (مرة واحدة)
create table profiles (
  id uuid primary key references auth.users on delete cascade,
  name text, email text,
  is_admin boolean not null default false
);
create table lessons (
  id bigint generated always as identity primary key,
  title text not null, video_url text, file_url text
);

create function new_user() returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into profiles (id, name, email) values (new.id, new.raw_user_meta_data->>'name', new.email);
  return new;
end $$;
create trigger on_signup after insert on auth.users for each row execute function new_user();

create function is_admin() returns boolean language sql security definer set search_path = public as $$
  select exists (select 1 from profiles where id = auth.uid() and is_admin)
$$;

alter table profiles enable row level security;
alter table lessons enable row level security;
create policy "read own or admin" on profiles for select to authenticated using (id = auth.uid() or is_admin());
create policy "students read" on lessons for select to authenticated using (true);
create policy "admin writes" on lessons for all to authenticated using (is_admin()) with check (is_admin());

-- بعد ما تعمل حسابك من صفحة الدخول، شغل السطر ده لوحده ببريدك:
-- update profiles set is_admin = true where email = 'you@example.com';
