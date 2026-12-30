do $$
declare
  tier text;
  gen text;
begin
  foreach tier in array array['3', '5', '7', '9'] loop
    foreach gen in array array['1st', '2nd', '3rd', '4th', '5th', '6th', '7th', '8th', '9th'] loop
      continue when tier = '9' and gen in ('1st', '2nd');
      execute format('alter type public.processor_enum add value if not exists %L', format('AMD Ryzen %s %s Gen', tier, gen));
    end loop;
  end loop;
end $$;
