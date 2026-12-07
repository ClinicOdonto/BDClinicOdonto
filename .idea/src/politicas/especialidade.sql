-- POLITICAS DE ESPECIALIDADE

--Recepcionista: visualizar, cadastrar, atualizar e excluir especialidades.
--Dentista: visualizar especialidades.
--Dentista: não pode cadastrar, atualizar ou excluir especialidades.

CREATE POLICY "recepcionista e dentista visualizam especialidades"
ON public.especialidade
FOR SELECT
TO authenticated
USING (
    public.is_recepcionista()
    OR public.is_dentista()
);

CREATE POLICY "recepcionista cadastra especialidades"
ON public.especialidade
FOR INSERT
TO authenticated
WITH CHECK (
    public.is_recepcionista()
);

CREATE POLICY "recepcionista atualiza especialidades"
ON public.especialidade
FOR UPDATE
TO authenticated
USING (public.is_recepcionista())
WITH CHECK (public.is_recepcionista());


CREATE POLICY "recepcionista exclui especialidades"
ON public.especialidade
FOR DELETE
TO authenticated
USING (public.is_recepcionista());