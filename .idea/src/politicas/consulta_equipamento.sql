-- POLITICAS DE CONSULTA_EQUIPAMENTO--

-- Recepcionista visualiza todos os registros.
-- Dentista visualiza somente os registros das próprias consultas.

CREATE POLICY "recepcionista e dentista visualizam utilizacao"
ON public.consulta_equipamento
FOR SELECT
TO authenticated
USING (
    public.is_recepcionista()
    OR EXISTS (
        SELECT 1
        FROM public.consultas c
        WHERE c.id = consulta_equipamento.id_consulta
        AND c.id_dentista = public.auth_dentista_id()
    )
);


CREATE POLICY "dentista registra utilizacao de equipamento"
ON public.consulta_equipamento
FOR INSERT
TO authenticated
WITH CHECK (
    public.is_dentista()
    AND EXISTS (
        SELECT 1
        FROM public.consultas c
        WHERE c.id = consulta_equipamento.id_consulta
        AND c.id_dentista = public.auth_dentista_id()
    )
);