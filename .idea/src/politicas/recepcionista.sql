-- POLITICA DE RECEPCIONISTA --

CREATE POLICY "recepcionista visualiza proprio cadastro"
ON public.recepcionistas
FOR SELECT
TO authenticated
USING (
    usuario_id = auth.uid()
);

CREATE POLICY "recepcionista atualiza proprio cadastro"
ON public.recepcionistas
FOR UPDATE
TO authenticated
USING (
    usuario_id = auth.uid()
)
WITH CHECK (
    usuario_id = auth.uid()
);
