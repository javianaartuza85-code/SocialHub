-- Permisos explícitos para la API de datos.
-- Los proyectos nuevos de Supabase pueden crearse SIN dar acceso automático a las
-- tablas nuevas ("Grant API access to new tables automatically" desmarcado).
-- Aquí lo damos de forma explícita. La seguridad real la ponen las políticas RLS:
-- todas las tablas tienen RLS activado y cada rol solo ve lo que le corresponde.

grant usage on schema public to authenticated, service_role;
grant select, insert, update, delete on all tables in schema public to authenticated, service_role;
grant usage, select on all sequences in schema public to authenticated, service_role;
grant execute on all functions in schema public to authenticated, service_role;

-- Los visitantes sin sesión (anon) no leen tablas directamente:
-- el portal del cliente funciona desde el servidor.
revoke all on all tables in schema public from anon;

-- Se vuelve a aplicar la regla de seguridad del perfil (solo nombre y foto editables)
revoke update on public.profiles from authenticated, anon;
grant update (full_name, avatar_url) on public.profiles to authenticated;
