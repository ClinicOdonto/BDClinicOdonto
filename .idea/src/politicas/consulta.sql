-- POLITICA DE CONSULTA--

--Recepcionista: visualizar, cadastrar, atualizar e excluir consultas.
--Dentista: visualizar e atualizar somente suas próprias consultas.
--Dentista: não pode cadastrar nem excluir consultas.

CREATE POLICY "recepcionista e dentista visualizam consultas"
ON public.consultas
FOR SELECT
TO authenticated
USING (
    public.is_recepcionista()
    OR id_dentista = public.auth_dentista_id()
);


CREATE POLICY "recepcionista cadastra consultas"
ON public.consultas
FOR INSERT
TO authenticated
WITH CHECK (
    public.is_recepcionista()
);


CREATE POLICY "recepcionista e dentista atualizam consultas"
ON public.consultas
FOR UPDATE
TO authenticated
USING (
    public.is_recepcionista()
    OR id_dentista = public.auth_dentista_id()
)
WITH CHECK (
    public.is_recepcionista()
    OR id_dentista = public.auth_dentista_id()
);


CREATE POLICY "recepcionista exclui consultas"
ON public.consultas
FOR DELETE
TO authenticated
USING (
    public.is_recepcionista()
);