-- Scrims are always played to 24 rounds: 12 per half.
-- NOT VALID: rows already saved are left as they are; new and edited scrims must follow the rule.
-- Demo rows are exempt so "Load demo data" keeps working.
alter table public.matches drop constraint if exists matches_scrim_24_rounds;
alter table public.matches add constraint matches_scrim_24_rounds check (
  match_type <> 'scrim' or is_demo or (our_t_rounds + opp_ct_rounds = 12 and our_ct_rounds + opp_t_rounds = 12)
) not valid;

-- New agents: Miks (controller) and Hush (duelist, released 27 Oct 2026).
insert into public.agents (name, role)
values ('Miks', 'controller'), ('Hush', 'duelist')
on conflict ((lower(name))) do nothing;

-- Keep the agent list alphabetical.
update public.agents a set sort_order = s.rn
from (select id, row_number() over (order by lower(name)) as rn from public.agents) s
where a.id = s.id;
