-- POLITICAS DE DENTISTA--

CREATE POLICY "recepcionista e dentista visualizam dentistas"
ON public.dentistas
FOR SELECT
TO authenticated
USING (
    public.is_recepcionista()
    OR usuario_id = auth.uid()
);

CREATE POLICY "recepcionista cadastra dentistas"
ON public.dentistas
FOR INSERT
TO authenticated
WITH CHECK (
    public.is_recepcionista()
);

CREATE POLICY "recepcionista e dentista atualizam dentistas"
ON public.dentistas
FOR UPDATE
TO authenticated
USING (
    public.is_recepcionista()
    OR usuario_id = auth.uid()
)
WITH CHECK (
    public.is_recepcionista()
    OR usuario_id = auth.uid()
);

CREATE POLICY "recepcionista exclui dentistas"
ON public.dentistas
FOR DELETE
TO authenticated
USING (
    public.is_recepcionista()
);
