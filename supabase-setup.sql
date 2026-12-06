create table profiles(id uuid primary key references auth.users on delete cascade, name text, email text, course text default '', total numeric default 0, rec_link text default '', mat_link text default '', code text);
create table payments(id bigserial primary key, student_id uuid references profiles(id) on delete cascade, amount numeric, paid_on date default current_date, note text);
create table attendance(student_id uuid references profiles(id) on delete cascade, day date, status text, primary key(student_id, day));
create table results(id bigserial primary key, student_id uuid references profiles(id) on delete cascade, exam text, marks numeric, max numeric default 100, exam_date date default current_date);
create table recordings(id bigserial primary key, title text, course text, url text);
create table settings(k text primary key, v text);

create function is_admin() returns boolean language sql stable as $$ select lower(coalesce(auth.jwt()->>'email',''))='ravitejamettupelli@gmail.com' $$;

alter table profiles enable row level security;
alter table payments enable row level security;
alter table attendance enable row level security;
alter table results enable row level security;
alter table recordings enable row level security;
alter table settings enable row level security;

create policy p_sel on profiles for select using (id=auth.uid() or is_admin());
create policy p_ins on profiles for insert with check ((id=auth.uid() and total=0 and rec_link='' and mat_link='') or is_admin());
create policy p_upd on profiles for update using (is_admin()) with check (is_admin());
create policy p_del on profiles for delete using (is_admin());

create policy pay_sel on payments for select using (student_id=auth.uid() or is_admin());
create policy pay_adm on payments for all using (is_admin()) with check (is_admin());
create policy att_sel on attendance for select using (student_id=auth.uid() or is_admin());
create policy att_adm on attendance for all using (is_admin()) with check (is_admin());
create policy res_sel on results for select using (student_id=auth.uid() or is_admin());
create policy res_adm on results for all using (is_admin()) with check (is_admin());

create policy rec_sel on recordings for select to authenticated using (true);
create policy rec_adm on recordings for all using (is_admin()) with check (is_admin());
create policy set_sel on settings for select to authenticated using (true);
create policy set_adm on settings for all using (is_admin()) with check (is_admin());
