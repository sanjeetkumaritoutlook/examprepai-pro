create table if not exists public.attempts (user_id uuid references auth.users on delete cascade not null, id uuid not null, payload jsonb not null, primary key(user_id,id));
alter table public.attempts enable row level security;
create policy "own attempts" on public.attempts for all to authenticated using (auth.uid()=user_id) with check (auth.uid()=user_id);
create table if not exists public.ai_quota (user_id uuid references auth.users on delete cascade, day date, count integer not null default 0, primary key(user_id,day));
alter table public.ai_quota enable row level security;
create or replace function public.consume_ai_quota() returns boolean language plpgsql security definer set search_path='' as $$
declare n integer; begin if auth.uid() is null then return false; end if;
insert into public.ai_quota(user_id,day,count) values(auth.uid(),current_date,1) on conflict(user_id,day) do update set count=ai_quota.count+1 where ai_quota.count<10 returning count into n; return n is not null; end; $$;
revoke all on function public.consume_ai_quota() from public; grant execute on function public.consume_ai_quota() to authenticated;
