-- POLITICA DE PACIENTE--

-- Recepcionista: cadastrar, visualizar, atualizar e excluir pacientes.
-- Dentista: visualizar somente pacientes que atende.
-- Dentista: não pode cadastrar, alterar ou excluir pacientes.

CREATE POLICY "recepcionista e dentista visualizam pacientes"
ON public.pacientes
FOR SELECT
TO authenticated
USING (
    public.is_recepcionista()
    OR EXISTS (
    SELECT 1
    FROM public.consultas c
    WHERE c.id_paciente = pacientes.id
    AND c.id_dentista = public.auth_dentista_id()
    )
);


CREATE POLICY "recepcionista cadastra pacientes"
ON public.pacientes
FOR INSERT
TO authenticated
WITH CHECK (
    public.is_recepcionista()
);



CREATE POLICY "recepcionista atualiza pacientes"
ON public.pacientes
FOR UPDATE
TO authenticated
USING (
    public.is_recepcionista()
)
WITH CHECK (
    public.is_recepcionista()
);


CREATE POLICY "recepcionista exclui pacientes"
ON public.pacientes
FOR DELETE
TO authenticated
USING (
    public.is_recepcionista()
);

CREATE POLICY "recepcionista e dentista visualizam prontuarios"
ON public.prontuario
FOR SELECT
TO authenticated
USING (
    public.is_recepcionista()
    OR EXISTS (
    SELECT 1
    FROM public.consultas c
    WHERE c.id_paciente = prontuario.id_paciente
    AND c.id_dentista = public.auth_dentista_id()
    )
);


CREATE POLICY "dentista cadastra prontuarios"
ON public.prontuario
FOR INSERT
TO authenticated
WITH CHECK (
    public.is_dentista()
    AND EXISTS (
        SELECT 1
        FROM public.consultas c
        WHERE c.id_paciente = prontuario.id_paciente
        AND c.id_dentista = public.auth_dentista_id()
    )
);

CREATE POLICY "dentista atualiza prontuarios"
ON public.prontuario
FOR UPDATE
TO authenticated
USING (
   public.is_dentista()
    AND EXISTS (
    SELECT 1
    FROM public.consultas c
    WHERE c.id_paciente = prontuario.id_paciente
    AND c.id_dentista = public.auth_dentista_id()
    )
)
WITH CHECK (
    public.is_dentista()
    AND EXISTS (
    SELECT 1
    FROM public.consultas c
    WHERE c.id_paciente = prontuario.id_paciente
    AND c.id_dentista = public.auth_dentista_id()
    )
);

CREATE POLICY "recepcionista e dentista visualizam pacientes"
ON public.pacientes
FOR SELECT
TO authenticated
USING (
    public.is_recepcionista()
    OR EXISTS (
       SELECT 1
        FROM public.consultas c
        WHERE c.id_paciente = pacientes.id
        AND c.id_dentista = public.auth_dentista_id()
    )
);