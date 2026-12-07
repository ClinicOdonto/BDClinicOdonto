-- POLITICA DE PRONTUARIO --

-- Recepcionista: visualizar todos os prontuários.
--Dentista: visualizar, cadastrar e atualizar prontuários dos pacientes que atende.
--Ambos: não podem excluir prontuários pelas políticas atuais.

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