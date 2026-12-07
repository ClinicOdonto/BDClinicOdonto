-- POLITICA DE documentos --

--Recepcionista (ADM): visualizar documentos.
--Dentista: visualizar, cadastrar e atualizar documentos dos pacientes que atende.
--Ambos: não podem excluir documentos pelas políticas RLS.

CREATE POLICY "recepcionista e dentista visualizam documentos"
ON public.documentos
FOR SELECT
TO authenticated
USING (
public.is_recepcionista()
    OR (
        public.is_dentista()
        AND EXISTS (
            SELECT 1
            FROM public.consultas c
            WHERE c.id_paciente = documentos.id_paciente
            AND c.id_dentista = public.auth_dentista_id()
        )
    )
);

CREATE POLICY "dentista cadastra documentos"
ON public.documentos
FOR INSERT
TO authenticated
WITH CHECK (
    public.is_dentista()
    AND EXISTS (
        SELECT 1
        FROM public.consultas c
        WHERE c.id_paciente = documentos.id_paciente
        AND c.id_dentista = public.auth_dentista_id()
    )
);

CREATE POLICY "dentista atualiza documentos"
ON public.documentos
FOR UPDATE
TO authenticated
USING (
    public.is_dentista()
    AND EXISTS (
        SELECT 1
        FROM public.consultas c
        WHERE c.id_paciente = documentos.id_paciente
        AND c.id_dentista = public.auth_dentista_id()
    )
)
WITH CHECK (
public.is_dentista()
    AND EXISTS (
        SELECT 1
        FROM public.consultas c
        WHERE c.id_paciente = documentos.id_paciente
        AND c.id_dentista = public.auth_dentista_id()
    )
);