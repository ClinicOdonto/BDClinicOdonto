-- POLITICA DE PAGAMENTO --

--Recepcionista (ADM): visualizar, cadastrar, atualizar e excluir pagamentos.
--Dentista: visualizar pagamentos somente das próprias consultas.
--Dentista: não pode cadastrar, atualizar ou excluir pagamentos.

CREATE POLICY "recepcionista e dentista visualizam pagamentos"
ON public.pagamento
FOR SELECT
TO authenticated
USING (
    public.is_recepcionista()
    OR EXISTS (
        SELECT 1
        FROM public.consultas c
        WHERE c.id = pagamento.id_consulta
        AND c.id_dentista = public.auth_dentista_id()
    )
);

CREATE POLICY "recepcionista cadastra pagamentos"
ON public.pagamento
FOR INSERT
TO authenticated
WITH CHECK (
    public.is_recepcionista()
);

CREATE POLICY "recepcionista atualiza pagamentos"
ON public.pagamento
FOR UPDATE
TO authenticated
USING (public.is_recepcionista())
WITH CHECK (public.is_recepcionista());


CREATE POLICY "recepcionista exclui pagamentos"
ON public.pagamento
FOR DELETE
TO authenticated
USING (public.is_recepcionista());
