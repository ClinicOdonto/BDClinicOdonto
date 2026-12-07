--Projeger dentista.usuario_id e recepcionistas.usuario_id
--impede que um dentista ou recepcionista altere o vinculo entre registro e o ususario autenticado

SELECT
    event_object_table AS tabela,
    trigger_name,
    action_timing,
    event_manipulation,
    action_statement
FROM information_schema.triggers
WHERE trigger_schema = 'public'
  AND event_object_table IN ('dentistas', 'recepcionistas')
ORDER BY event_object_table, trigger_name;
