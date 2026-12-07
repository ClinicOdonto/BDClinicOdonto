-- POLITICA DE categoria_equip --

--Recepcionista (ADM): administra categorias, instrumentais e kits.
--Dentista: consulta categorias, instrumentais, kits e disponibilidade; registra os instrumentais utilizados
-- nas próprias consultas.

CREATE POLICY "recepcionista e dentista visualizam categorias"
ON public.categoria_equip
FOR SELECT
TO authenticated
USING (
    public.is_recepcionista()
    OR public.is_dentista()
);


CREATE POLICY "recepcionista cadastra categorias"
ON public.categoria_equip
FOR INSERT
TO authenticated
WITH CHECK (
    public.is_recepcionista()
);


CREATE POLICY "recepcionista atualiza categorias"
ON public.categoria_equip
FOR UPDATE
TO authenticated
USING (
    public.is_recepcionista()
)
WITH CHECK (
    public.is_recepcionista()
);


CREATE POLICY "recepcionista exclui categorias"
ON public.categoria_equip
FOR DELETE
TO authenticated
USING (
    public.is_recepcionista()
);