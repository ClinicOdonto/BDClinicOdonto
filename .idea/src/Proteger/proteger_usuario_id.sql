--Protege que usuarios autenticados alterem usuario_id do proprio registro

CREATE OR REPLACE FUNCTION public.proteger_usuario_id()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
    IF OLD.usuario_id IS DISTINCT FROM NEW.usuario_id
       AND auth.uid() IS NOT NULL
       AND NOT public.is_recepcionista() THEN
        RAISE EXCEPTION 'Você não tem permissão para alterar o vínculo do usuário.';
END IF;

RETURN NEW;
END;
$$;