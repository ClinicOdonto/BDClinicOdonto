-- POLITICAS DE EQUIPAMENTO --

CREATE POLICY "recepcionista e dentista visualizam equipamentos"
ON public.equipamento
FOR SELECT
TO authenticated
USING (
    public.is_recepcionista()
    OR public.is_dentista()
);


CREATE POLICY "recepcionista cadastra equipamentos"
ON public.equipamento
FOR INSERT
TO authenticated
WITH CHECK (
    public.is_recepcionista()
);


CREATE POLICY "recepcionista atualiza equipamentos"
ON public.equipamento
FOR UPDATE
TO authenticated
USING (
    public.is_recepcionista()
)
WITH CHECK (
    public.is_recepcionista()
);


CREATE POLICY "recepcionista exclui equipamentos"
ON public.equipamento
FOR DELETE
TO authenticated
USING (
    public.is_recepcionista()
);