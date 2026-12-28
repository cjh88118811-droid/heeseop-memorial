create table if not exists public.memorial_score (
  id integer primary key check (id = 1),
  score bigint not null default 0
);
insert into public.memorial_score (id, score) values (1, 0) on conflict (id) do nothing;
alter table public.memorial_score enable row level security;
create policy "Anyone can read memorial score"
on public.memorial_score for select to anon using (true);
create or replace function public.increment_memorial_score()
returns bigint language plpgsql security definer set search_path = public as $$
declare new_score bigint;
begin
  update public.memorial_score set score = score + 1 where id = 1 returning score into new_score;
  return new_score;
end;
$$;
grant select on public.memorial_score to anon;
grant execute on function public.increment_memorial_score() to anon;
alter publication supabase_realtime add table public.memorial_score;
