-- Proteção da tabela dentistas
CREATE TRIGGER trg_proteger_usuario_id_dentistas
    BEFORE UPDATE OF usuario_id
    ON public.dentistas
    FOR EACH ROW
    EXECUTE FUNCTION public.proteger_usuario_id();


-- Proteção da tabela recepcionistas
CREATE TRIGGER trg_proteger_usuario_id_recepcionistas
    BEFORE UPDATE OF usuario_id
    ON public.recepcionistas
    FOR EACH ROW
    EXECUTE FUNCTION public.proteger_usuario_id();