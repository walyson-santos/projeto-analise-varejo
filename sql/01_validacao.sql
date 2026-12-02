-- Visão geral das colunas, tipo dos dados de todas as tabelas do projeto de varejo.

select
    table_name,
    column_name,
    data_type,
    numeric_precision,
    numeric_scale
from information_schema.columns
where table_name IN (
    'produtos',
    'lojas',
    'clientes',
    'vendedores',
    'vendas',
    'devolucoes'
)
order by
    table_name, ordinal_position


-- Verificando as PKs e FKs 

select
    tc.table_name,
    kcu.column_name,
    tc.constraint_type
from information_schema.table_constraints as tc
inner join information_schema.key_column_usage as kcu
    on tc.constraint_name = kcu.constraint_name
    and tc.table_name = kcu.table_name
where tc.constraint_type = 'FOREIGN KEY' AND tc.table_schema = 'public'
order by tc.table_name



select
	tc.table_name as tabela_origem,
	kcu.column_name as coluna_fk,
	ccu.table_name as tabela_referenciada,
	ccu.column_name as coluna_referenciada
from information_schema.table_constraints as tc
inner join information_schema.key_column_usage as kcu
	on tc.constraint_name = kcu.constraint_name
	and tc.table_schema = kcu.table_schema
inner join information_schema.constraint_column_usage as ccu
	on tc.constraint_name = ccu.constraint_name
	and tc.table_schema = ccu.table_schema
where tc.constraint_type = 'FOREIGN KEY' and tc.table_schema = 'public'


-- Relacionamento tabela x nome da coluna x coluna que refere-se a pk ou a um relacionamento entre tabelas fk com pk

select table_name,
	column_name,
	constraint_name
from information_schema.key_column_usage
where table_schema = 'public'
order by table_name


-- descobrir quem é referenciado

select
    table_name,
    column_name,
    constraint_name
from information_schema.constraint_column_usage
where table_schema = 'public'
order by table_name



select kcu.table_name,
	kcu.column_name,
	kcu.constraint_name,
	ccu.table_name,
	ccu.column_name
from information_schema.key_column_usage as kcu
join information_schema.constraint_column_usage as ccu
	on kcu.constraint_name = ccu.constraint_name
where kcu.table_schema = 'public' and kcu.table_schema = ccu.table_schema and kcu.constraint_name LIKE 'fk\_%' ESCAPE '\'
order by kcu.table_name

-------------------------------------------------------------------------------------------------------------------------------------------------

-- Etapa A — Conferência geral das bases

-- 1.Confirmar a quantidade de linhas das seis tabelas.

select count(*) from vendedores

--##############################################################################################################################
--######################################## VOLTAR NESSA QUERY DEPOIS ###########################################################
--##############################################################################################################################

-- 2.Verificar se existem campos obrigatórios sem preenchimento.

select * from clientes 
where id_cliente is null 


SELECT 
    string_agg(
        format('SELECT %L AS coluna, COUNT(*) FILTER (WHERE %I IS NULL) AS total_nulos FROM %I.%I', 
            column_name, column_name, table_schema, table_name),
        ' UNION ALL '
    ) || ';' AS query_vertical
FROM information_schema.columns
WHERE table_name = 'vendedores'
  AND table_schema = 'public' -- Ajuste o schema se necessário (ex: 'my_schema')

-- clientes nulos:
SELECT 'id_cliente' AS coluna, COUNT(*) FILTER (WHERE id_cliente IS NULL) AS total_nulos FROM public.clientes UNION ALL SELECT 'segmento_cliente' AS coluna, COUNT(*) FILTER (WHERE segmento_cliente IS NULL) AS total_nulos FROM public.clientes UNION ALL SELECT 'data_cadastro' AS coluna, COUNT(*) FILTER (WHERE data_cadastro IS NULL) AS total_nulos FROM public.clientes UNION ALL SELECT 'tipo_cliente' AS coluna, COUNT(*) FILTER (WHERE tipo_cliente IS NULL) AS total_nulos FROM public.clientes
-- devolucoes nulas:
SELECT 'id_devolucao' AS coluna, COUNT(*) FILTER (WHERE id_devolucao IS NULL) AS total_nulos FROM public.devolucoes UNION ALL SELECT 'id_item_venda' AS coluna, COUNT(*) FILTER (WHERE id_item_venda IS NULL) AS total_nulos FROM public.devolucoes UNION ALL SELECT 'data_devolucao' AS coluna, COUNT(*) FILTER (WHERE data_devolucao IS NULL) AS total_nulos FROM public.devolucoes UNION ALL SELECT 'quantidade_devolvida' AS coluna, COUNT(*) FILTER (WHERE quantidade_devolvida IS NULL) AS total_nulos FROM public.devolucoes UNION ALL SELECT 'valor_reembolsado' AS coluna, COUNT(*) FILTER (WHERE valor_reembolsado IS NULL) AS total_nulos FROM public.devolucoes UNION ALL SELECT 'quantidade_reintegrada_estoque' AS coluna, COUNT(*) FILTER (WHERE quantidade_reintegrada_estoque IS NULL) AS total_nulos FROM public.devolucoes UNION ALL SELECT 'motivo_devolucao' AS coluna, COUNT(*) FILTER (WHERE motivo_devolucao IS NULL) AS total_nulos FROM public.devolucoes;
-- lojas nulas:
SELECT 'id_loja' AS coluna, COUNT(*) FILTER (WHERE id_loja IS NULL) AS total_nulos FROM public.lojas UNION ALL SELECT 'nome_loja' AS coluna, COUNT(*) FILTER (WHERE nome_loja IS NULL) AS total_nulos FROM public.lojas UNION ALL SELECT 'cidade' AS coluna, COUNT(*) FILTER (WHERE cidade IS NULL) AS total_nulos FROM public.lojas UNION ALL SELECT 'estado' AS coluna, COUNT(*) FILTER (WHERE estado IS NULL) AS total_nulos FROM public.lojas UNION ALL SELECT 'regiao' AS coluna, COUNT(*) FILTER (WHERE regiao IS NULL) AS total_nulos FROM public.lojas UNION ALL SELECT 'data_abertura' AS coluna, COUNT(*) FILTER (WHERE data_abertura IS NULL) AS total_nulos FROM public.lojas UNION ALL SELECT 'tipo_loja' AS coluna, COUNT(*) FILTER (WHERE tipo_loja IS NULL) AS total_nulos FROM public.lojas;
-- produtos nulos:
SELECT 'id_produto' AS coluna, COUNT(*) FILTER (WHERE id_produto IS NULL) AS total_nulos FROM public.produtos UNION ALL SELECT 'nome_produto' AS coluna, COUNT(*) FILTER (WHERE nome_produto IS NULL) AS total_nulos FROM public.produtos UNION ALL SELECT 'categoria' AS coluna, COUNT(*) FILTER (WHERE categoria IS NULL) AS total_nulos FROM public.produtos UNION ALL SELECT 'subcategoria' AS coluna, COUNT(*) FILTER (WHERE subcategoria IS NULL) AS total_nulos FROM public.produtos UNION ALL SELECT 'marca' AS coluna, COUNT(*) FILTER (WHERE marca IS NULL) AS total_nulos FROM public.produtos UNION ALL SELECT 'unidade_medida' AS coluna, COUNT(*) FILTER (WHERE unidade_medida IS NULL) AS total_nulos FROM public.produtos UNION ALL SELECT 'preco_lista_atual' AS coluna, COUNT(*) FILTER (WHERE preco_lista_atual IS NULL) AS total_nulos FROM public.produtos;
-- vendas nulas:
SELECT 'id_item_venda' AS coluna, COUNT(*) FILTER (WHERE id_item_venda IS NULL) AS total_nulos FROM public.vendas UNION ALL SELECT 'id_venda' AS coluna, COUNT(*) FILTER (WHERE id_venda IS NULL) AS total_nulos FROM public.vendas UNION ALL SELECT 'data_venda' AS coluna, COUNT(*) FILTER (WHERE data_venda IS NULL) AS total_nulos FROM public.vendas UNION ALL SELECT 'id_produto' AS coluna, COUNT(*) FILTER (WHERE id_produto IS NULL) AS total_nulos FROM public.vendas UNION ALL SELECT 'id_loja' AS coluna, COUNT(*) FILTER (WHERE id_loja IS NULL) AS total_nulos FROM public.vendas UNION ALL SELECT 'id_cliente' AS coluna, COUNT(*) FILTER (WHERE id_cliente IS NULL) AS total_nulos FROM public.vendas UNION ALL SELECT 'id_vendedor' AS coluna, COUNT(*) FILTER (WHERE id_vendedor IS NULL) AS total_nulos FROM public.vendas UNION ALL SELECT 'quantidade' AS coluna, COUNT(*) FILTER (WHERE quantidade IS NULL) AS total_nulos FROM public.vendas UNION ALL SELECT 'preco_unitario' AS coluna, COUNT(*) FILTER (WHERE preco_unitario IS NULL) AS total_nulos FROM public.vendas UNION ALL SELECT 'desconto_total_item' AS coluna, COUNT(*) FILTER (WHERE desconto_total_item IS NULL) AS total_nulos FROM public.vendas UNION ALL SELECT 'custo_unitario_historico' AS coluna, COUNT(*) FILTER (WHERE custo_unitario_historico IS NULL) AS total_nulos FROM public.vendas;
-- vendedores nulos:
SELECT 'id_vendedor' AS coluna, COUNT(*) FILTER (WHERE id_vendedor IS NULL) AS total_nulos FROM public.vendedores UNION ALL SELECT 'id_loja' AS coluna, COUNT(*) FILTER (WHERE id_loja IS NULL) AS total_nulos FROM public.vendedores UNION ALL SELECT 'nome_vendedor' AS coluna, COUNT(*) FILTER (WHERE nome_vendedor IS NULL) AS total_nulos FROM public.vendedores UNION ALL SELECT 'equipe' AS coluna, COUNT(*) FILTER (WHERE equipe IS NULL) AS total_nulos FROM public.vendedores UNION ALL SELECT 'data_admissao' AS coluna, COUNT(*) FILTER (WHERE data_admissao IS NULL) AS total_nulos FROM public.vendedores;


-- 3.Conferir chaves e registros repetidos:

-- MEU JEITO:

select * from clientes

select id_cliente, count(*) as contagem
from clientes
group by id_cliente
having count(*) > 1
order by contagem desc


select segmento_cliente, data_cadastro, tipo_cliente, count(*) as contagem
from clientes
group by segmento_cliente, data_cadastro, tipo_cliente
having count(*) > 1
order by contagem desc

select id_cliente
from clientes 
where segmento_cliente = 'Pessoa física' and data_cadastro = '2023-01-11' and tipo_cliente = 'Recorrente'

--##############################################################################################################################
--############################## AUTOMATIZADO COM O INFORMATION_SCHEMA #########################################################
--##############################################################################################################################


-- JEITO DA IA:

SELECT 
    format('SELECT %L AS tabela, %L AS coluna, COUNT(%I) - COUNT(DISTINCT %I) AS total_duplicados FROM %I.%I;',
           t.table_name, c.column_name, c.column_name, c.column_name, t.table_schema, t.table_name) AS query_checagem
FROM information_schema.tables t
JOIN information_schema.columns c 
    ON t.table_schema = c.table_schema AND t.table_name = c.table_name
WHERE t.table_schema = 'public' -- Ajuste o schema se precisar (ex: 'dados', 'staging')
  AND t.table_type = 'BASE TABLE'
  AND c.column_name LIKE '%id_%'; -- Agora pega qualquer coluna que tenha 'id' no nome


SELECT 'lojas' AS tabela, 'id_loja' AS coluna_pk, COUNT(id_loja) - COUNT(DISTINCT id_loja) AS total_duplicados FROM public.lojas
UNION ALL
SELECT 'vendedores', 'id_vendedor', COUNT(id_vendedor) - COUNT(DISTINCT id_vendedor) FROM public.vendedores
UNION ALL
SELECT 'produtos', 'id_produto', COUNT(id_produto) - COUNT(DISTINCT id_produto) FROM public.produtos
UNION ALL
SELECT 'clientes', 'id_cliente', COUNT(id_cliente) - COUNT(DISTINCT id_cliente) FROM public.clientes
UNION ALL
SELECT 'vendas', 'id_item_venda', COUNT(id_item_venda) - COUNT(DISTINCT id_item_venda) FROM public.vendas
UNION ALL
SELECT 'devolucoes', 'id_devolucao', COUNT(id_devolucao) - COUNT(DISTINCT id_devolucao) FROM public.devolucoes;


-- 4.Identificar quantidades, preços, custos e valores financeiros inválidos.

-- MEU JEITO:

select * from vendas
where quantidade <= 0 or preco_unitario <= 0 or desconto_total_item < 0 or custo_unitario_historico <= 0

select * from produtos
where preco_lista_atual <= 0 

select * from devolucoes
where quantidade_devolvida <= 0 or valor_reembolsado <= 0 or quantidade_reintegrada_estoque < 0


-- 5.Conferir períodos de vendas, devoluções, cadastros, admissões e inaugurações.

select min(data_admissao), max(data_admissao) from vendedores
select * from vendedores

------------------------------------------------------------------------------------------------------------------------------------------------------

-- Etapa B — Integridade referencial

-- MEU JEITO:

-- 6. vendas.id_produto → produtos.id_produto

select v.id_item_venda, v.id_venda, v.id_produto 
from vendas as v
left join produtos as p
	on v.id_produto = p.id_produto
where p.id_produto is null

-- 6. vendas.id_loja → lojas.id_loja

select v.id_item_venda, v.id_venda, v.id_loja
from vendas as v
left join lojas as l
	on v.id_loja = l.id_loja
where l.id_loja is null

-- 6. vendas.id_cliente → clientes.id_cliente

select v.id_item_venda, v.id_venda, v.id_cliente
from vendas as v
left join clientes as c
	on v.id_cliente = c.id_cliente
where c.id_cliente is null

-- 6. vendas.id_vendedor → vendedores.id_vendedor

select v.id_item_venda, v.id_venda, v.id_vendedor
from vendas as v
left join vendedores as ve
	on v.id_vendedor = ve.id_vendedor
where ve.id_vendedor is null


-- 6. vendedores.id_loja → lojas.id_loja

select vd.id_vendedor, vd.id_loja
from vendedores as vd
left join lojas as l
	on l.id_loja = vd.id_loja
where l.id_loja is null

-- 6. devolucoes.id_item_venda → vendas.id_item_venda

select dev.id_devolucao, dev.id_item_venda
from devolucoes as dev
left join vendas as v
	on dev.id_devolucao = v.id_item_venda
where dev.id_devolucao is null

-- JEITO DA IA:

SELECT 'vendas -> produtos' AS relacao, COUNT(*) AS qtd_orfaos
FROM public.vendas v LEFT JOIN public.produtos p ON v.id_produto = p.id_produto WHERE p.id_produto IS NULL
UNION ALL
SELECT 'vendas -> clientes', COUNT(*)
FROM public.vendas v LEFT JOIN public.clientes c ON v.id_cliente = c.id_cliente WHERE c.id_cliente IS NULL
UNION ALL
SELECT 'vendas -> lojas', COUNT(*)
FROM public.vendas v LEFT JOIN public.lojas l ON v.id_loja = l.id_loja WHERE l.id_loja IS NULL
UNION ALL
SELECT 'vendas -> vendedores', COUNT(*)
FROM public.vendas v LEFT JOIN public.vendedores vd ON v.id_vendedor = vd.id_vendedor WHERE vd.id_vendedor IS NULL
UNION ALL
SELECT 'vendedores -> lojas', COUNT(*)
FROM public.vendedores vd LEFT JOIN public.lojas l ON vd.id_loja = l.id_loja WHERE l.id_loja IS NULL



--------------------------------------------------------------------------------------------------------------------------------------------------

-- Etapa C — Regras de negócio e cronologia

-- MEU JEITO:

-- Vendas antes da inauguração

select * 
from lojas as l 
inner join vendas as v
	on l.id_loja = v.id_loja
where l.data_abertura > v.data_venda

-- 	Vendas antes do cadastro

select *
from clientes as c
inner join vendas as v
	on c.id_cliente = v.id_cliente
where c.data_cadastro > v.data_venda

-- Vendas antes da admissão

select *
from vendedores as ven
inner join vendas as v
	on ven.id_vendedor = v.id_vendedor
where ven.data_admissao > v.data_venda

-- Loja do vendedor x loja da venda

select * 
from vendedores as ven
inner join vendas as v
	on ven.id_vendedor = v.id_vendedor
where  ven.id_loja <> v.id_loja


-- Devoluções anteriores à venda

select *
from devolucoes as dev
inner join vendas as v
	on dev.id_item_venda = v.id_item_venda
where dev.data_devolucao < v.data_venda


-- Prazo das devoluções
-- COMO EU FIZ:

with table_suporte as (
	select 
		case
			when (dev.data_devolucao - v.data_venda) > 30 then 'Fora do prazo'
			else 'Dentro do prazo' 
		end as status_vendas
	from devolucoes as dev
	inner join vendas as v
		on dev.id_item_venda = v.id_item_venda
	where dev.data_devolucao >=  v.data_venda
)

select *
from table_suporte
where status_vendas = 'Fora do prazo'

-- COMO A IA FEZ:
	
WITH table_suporte AS (
    SELECT 
        (dev.data_devolucao - v.data_venda) AS dias_corridos,
        CASE
            WHEN (dev.data_devolucao - v.data_venda) > 30 THEN 'Fora do prazo'
            ELSE 'Dentro do prazo' 
        END AS status_vendas
    FROM devolucoes AS dev
    INNER JOIN vendas AS v
        ON dev.id_item_venda = v.id_item_venda
    WHERE dev.data_devolucao >= v.data_venda
)
SELECT 
    status_vendas, 
    COUNT(*) AS total_registros,
    MIN(dias_corridos) AS menor_prazo_dias,
    MAX(dias_corridos) AS maior_prazo_dias
FROM table_suporte
GROUP BY status_vendas;


-- Quantidade devolvida

select * 
from devolucoes as dev
inner join vendas as v
	on dev.id_item_venda = v.id_item_venda
where dev.quantidade_devolvida > v.quantidade



-- Quantidade reintegrada

select * 
from devolucoes
where quantidade_devolvida < quantidade_reintegrada_estoque


------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Etapa D — Validações financeiras

-- Valor bruto:

with table_auxiliar as (
	select preco_unitario * quantidade as valor_bruto
	from vendas
)

select sum(valor_bruto) as valor_bruto_total
from table_auxiliar

-- 10114495.23

-- Descontos:


with calculo_bruto as (

	select 
		desconto_total_item,
		preco_unitario * quantidade as valor_bruto
	from vendas
),

calculo_desconto as (

	select 
		valor_bruto,
		desconto_total_item,
		valor_bruto - desconto_total_item as valor_com_desconto
	from calculo_bruto
),

calculo_total_com_desconto as (
	select
		sum(valor_bruto) as faturamento_total,
		sum(desconto_total_item) as total_descontos,
		sum(valor_com_desconto) as valor_total_com_desconto
		from calculo_desconto
)

select *
from calculo_total_com_desconto

-- 10114495.23	255172.72	9859322.51

-- Reembolsos (Conferir o valor reembolsado considerando o desconto proporcional)

with calculo_valor_pago as (
	select 
		v.id_item_venda,
		v.quantidade, 
		v.desconto_total_item,
		dev.valor_reembolsado,
		(v.preco_unitario * v.quantidade) - v.desconto_total_item as valor_pago
	from devolucoes as dev 
	join vendas as v
		on dev.id_item_venda = v.id_item_venda
)

select id_item_venda,desconto_total_item, quantidade, valor_pago, valor_reembolsado
from  calculo_valor_pago


-- Custos (Conferir o custo histórico e o tratamento das devoluções reintegradas)

-- Se o custo total original corresponde à quantidade vendida multiplicada pelo custo unitário histórico: 6839472.07

with suporte as (
	select 
		custo_unitario_historico,
		quantidade * custo_unitario_historico as custo_calculado
	from vendas
)
select sum(custo_calculado) as custo_total_calculado
from suporte

-- Se a quantidade reintegrada nunca é maior que a quantidade devolvida: nunca é maior 

select * 
from devolucoes
where quantidade_reintegrada_estoque > quantidade_devolvida


-- Se o custo das unidades reintegradas está sendo descontado corretamente do custo das mercadorias vendidas.
with devolucoes_por_item as (
    select
        id_item_venda,
        sum(quantidade_devolvida) as qnt_devolvida,
        sum(quantidade_reintegrada_estoque) as qnt_reintegrada
    from devolucoes
    group by id_item_venda
),
	aux as (
	select 
		v.id_item_venda,
		v.quantidade,
		v.custo_unitario_historico,
		coalesce(di.qnt_devolvida, 0),
		coalesce(di.qnt_reintegrada, 0),
		v.quantidade * v.custo_unitario_historico as custo_original,
		coalesce(di.qnt_reintegrada, 0) * v.custo_unitario_historico AS custo_revertido,
		(v.quantidade - COALESCE(di.qnt_reintegrada, 0)) * v.custo_unitario_historico AS custo_reconhecido
	from vendas as v
	left join devolucoes_por_item as di
		on di.id_item_venda = v.id_item_venda
)
select *
from aux
where custo_reconhecido != custo_original - custo_revertido

with auxi as (
	select v.custo_unitario_historico * d.quantidade_reintegrada_estoque as custo
	from vendas as v
	left join devolucoes as d
		on v.id_item_venda = d.id_item_venda
)
select sum(custo)
from auxi

select * from devolucoes



select d.quantidade_reintegrada_estoque * v.preco_unitario as custo
from vendas as v
left join devolucoes as d
	on v.id_item_venda = d.id_item_venda


-- Etapa 1 — Reconciliação do faturamento líquido mensal

select 
	sum(v.quantidade * v.preco_unitario) - sum(v.desconto_total_item) - sum(coalesce(d.valor_reembolsado, 0)) as faturamento_liquido,
	date_trunc('month', v.data_venda) as mes,
	sum(coalesce(d.valor_reembolsado, 0)) as valor_total_reembolsado,
	sum(v.quantidade * v.preco_unitario) as valor_bruto_por_venda,
	sum(v.desconto_total_item) as desconto_total
from vendas as v
left join (
	select 
		id_item_venda,
		sum(valor_reembolsado) as valor_reembolsado
	from devolucoes
	group by id_item_venda
) as d
	on v.id_item_venda = d.id_item_venda
group by 2
order by 2

select * from vendas


--##############################################################################################################################
--############################## QUERY A SER ESTUDADA MELHOR #########################################################
--##############################################################################################################################



with faturamento_mensal as (
	select 
		sum(v.quantidade * v.preco_unitario) - sum(v.desconto_total_item) - sum(coalesce(d.valor_reembolsado, 0)) as faturamento_liquido,
		date_trunc('month', v.data_venda) as mes,
		sum(coalesce(d.valor_reembolsado, 0)) as valor_total_reembolsado,
		sum(v.quantidade * v.preco_unitario) as valor_bruto_por_venda,
		sum(v.desconto_total_item) as desconto_total
	from vendas as v
	left join (
		select 
			id_item_venda,
			sum(valor_reembolsado) as valor_reembolsado
		from devolucoes
		group by id_item_venda
	) as d
		on v.id_item_venda = d.id_item_venda
	group by 2
	order by 2
),
comparacao as (
	select 
		mes,
		faturamento_liquido,
		lag(faturamento_liquido,1) over (order by mes) as faturamento_mes_anterior
	from faturamento_mensal
)
select 
	mes, 
	faturamento_liquido,
	faturamento_mes_anterior,
	case
		when faturamento_mes_anterior = 0 or faturamento_mes_anterior is null then NULL
		else(faturamento_liquido - faturamento_mes_anterior) / faturamento_mes_anterior * 100
	end as variacao_mom_percentual
from comparacao
order by mes



with complemento as (
	select 
		date_trunc('month', v.data_venda) as mes,
		v.id_item_venda,
		v.quantidade - COALESCE(d.total_reintegrado, 0) as qnt_reconhecida,
		(v.quantidade - coalesce(d.total_reintegrado, 0)) * v.custo_unitario_historico as custo_reconhecido
	from vendas as v
	left join (
		select
		    id_item_venda,
		    sum(quantidade_reintegrada_estoque) as total_reintegrado
		from devolucoes
		group by id_item_venda
	) as d
		on v.id_item_venda = d.id_item_venda
)
select mes, sum(custo_reconhecido)
from complemento
group by mes
order by mes

-- Custo reconhecido = (Quantidade vendida - Quantidade reintegrada) * Custo unitario
-- Lucro = Faturamento liquido - Custo reconhecido
-- Marge(%) = Lucro bruto / Faturamento liquido * 100

with complemento as (
	select 
		date_trunc('month', v.data_venda) as mes,
		(v.quantidade * v.preco_unitario) - (v.desconto_total_item) - (coalesce(d.valor_reembolsado, 0)) as faturamento_liquido,
		(v.quantidade - coalesce(d.total_reintegrado, 0)) * v.custo_unitario_historico as custo_reconhecido
	from vendas as v
	left join (
		select
		    id_item_venda,
		    sum(quantidade_reintegrada_estoque) as total_reintegrado,
			sum(valor_reembolsado) as valor_reembolsado
		from devolucoes
		group by id_item_venda
	) as d
		on v.id_item_venda = d.id_item_venda
)

select
    mes,
    sum(faturamento_liquido) as faturamento_liquido,
    sum(custo_reconhecido) as custo_reconhecido,
    sum(faturamento_liquido) - sum(custo_reconhecido) as lucro_bruto,
	((sum(faturamento_liquido) - sum(custo_reconhecido))
    	/ nullif(sum(faturamento_liquido), 0)) * 100 as margem_bruta_percentual
from complemento
group by mes
order by mes


---------------------------------------------


with complemento as (
    select 
        date_trunc('month', v.data_venda) as mes,
        (v.quantidade * v.preco_unitario)
            - v.desconto_total_item
            - coalesce(d.valor_reembolsado, 0) as faturamento_liquido,
        (v.quantidade - coalesce(d.total_reintegrado, 0))
            * v.custo_unitario_historico as custo_reconhecido
    from vendas as v
    left join (
        select
            id_item_venda,
            sum(quantidade_reintegrada_estoque) as total_reintegrado,
            sum(valor_reembolsado) as valor_reembolsado
        from devolucoes
        group by id_item_venda
    ) as d
        on v.id_item_venda = d.id_item_venda
),

rentabilidade_mensal as (
    select
        mes,
        sum(faturamento_liquido) as faturamento_liquido,
        sum(custo_reconhecido) as custo_reconhecido,
        sum(faturamento_liquido) - sum(custo_reconhecido) as lucro_bruto,
        (
            (sum(faturamento_liquido) - sum(custo_reconhecido))
            / nullif(sum(faturamento_liquido), 0)
        ) * 100 as margem_bruta
    from complemento
    group by mes
),

comparacao as (
    select
        mes,
        margem_bruta,
        lag(margem_bruta, 1) over (
            order by mes
        ) as margem_mes_anterior
    from rentabilidade_mensal
)

select
    mes,
    round(margem_bruta, 2) as margem_bruta,
    round(margem_mes_anterior, 2) as margem_mes_anterior,
    round(margem_bruta - margem_mes_anterior, 2) as variacao_pontos_percentuais
from comparacao
order by mes


-- ANÁLISE DE NEGÓCIOS:


with devolucoes_por_item as (
    select
        id_item_venda,
        sum(valor_reembolsado) as total_reembolsado
    from devolucoes
    group by id_item_venda
),

faturamento_mensal as (
    select
        date_trunc('month', v.data_venda) as mes,
        l.estado as estado,
        l.regiao as regiao,
        sum(
            (v.quantidade * v.preco_unitario)
            - v.desconto_total_item
            - coalesce(d.total_reembolsado, 0)
        ) as faturamento_liquido
    from vendas as v
    join lojas as l
        on v.id_loja = l.id_loja
    left join devolucoes_por_item as d
        on v.id_item_venda = d.id_item_venda
    group by
        date_trunc('month', v.data_venda),
        l.estado,
        l.regiao
)

select
    mes,
    estado,
    regiao,
    faturamento_liquido,
    case
        when faturamento_liquido > 80000 then 'Alto'
        when faturamento_liquido >= 40000 then 'Médio'
        when faturamento_liquido < 40000 then 'Baixo'
    end as classificacao_faturamento
from faturamento_mensal
order by mes, estado




with devolucoes_por_item as (
    select
        id_item_venda,
        sum(valor_reembolsado) as total_reembolsado
    from devolucoes
    group by id_item_venda
),

faturamento_mensal as (
    select
        date_trunc('month', v.data_venda) as mes,
        l.estado,
        l.regiao,
        sum(
            (v.quantidade * v.preco_unitario)
            - v.desconto_total_item
            - coalesce(d.total_reembolsado, 0)
        ) as faturamento_liquido
    from vendas as v
    join lojas as l
        on v.id_loja = l.id_loja
    left join devolucoes_por_item as d
        on v.id_item_venda = d.id_item_venda
    group by
        date_trunc('month', v.data_venda),
        l.estado,
        l.regiao
),

comparacao_mensal as (
    select
        mes,
        estado,
        regiao,
        faturamento_liquido,

        lag(faturamento_liquido) over (
            partition by estado
            order by mes
        ) as faturamento_mes_anterior

    from faturamento_mensal
)

select
    mes,
    estado,
    regiao,
    round(faturamento_liquido, 2) as faturamento_liquido,
    round(faturamento_mes_anterior, 2) as faturamento_mes_anterior,

    round(
        (
            (faturamento_liquido - faturamento_mes_anterior)
            / nullif(faturamento_mes_anterior, 0)
        ) * 100,
        2
    ) as variacao_percentual,

    case
        when faturamento_mes_anterior is null then 'Sem histórico'
        when faturamento_liquido > faturamento_mes_anterior then 'Crescimento'
        when faturamento_liquido < faturamento_mes_anterior then 'Queda'
        else 'Estável'
    end as situacao

from comparacao_mensal
order by estado, mes


-- As 20 maiores perdas financeiras entre meses consecutivos, considerando todas as lojas


with devolucoes_por_item as (
    select
        id_item_venda,
        sum(valor_reembolsado) as total_reembolsado
    from devolucoes
    group by id_item_venda
),

faturamento_mensal as (
    select
        date_trunc('month', v.data_venda) as mes,
        l.id_loja,
        l.estado,
        l.regiao,
        sum(
            (v.quantidade * v.preco_unitario)
            - v.desconto_total_item
            - coalesce(d.total_reembolsado, 0)
        ) as faturamento_liquido
    from vendas as v
    join lojas as l
        on v.id_loja = l.id_loja
    left join devolucoes_por_item as d
        on v.id_item_venda = d.id_item_venda
    group by
        date_trunc('month', v.data_venda),
        l.id_loja,
        l.estado,
        l.regiao
),

comparacao_mensal as (
    select
        mes,
        id_loja,
        estado,
        regiao,
        faturamento_liquido,
        lag(faturamento_liquido) over (
            partition by id_loja
            order by mes
        ) as faturamento_mes_anterior
    from faturamento_mensal
),

analise_quedas as (
    select
        mes,
        id_loja,
        estado,
        regiao,
        round(faturamento_liquido, 2) as faturamento_liquido,
        round(faturamento_mes_anterior, 2) as faturamento_mes_anterior,
        round(
            faturamento_liquido - faturamento_mes_anterior,
            2
        ) as variacao_absoluta,
        round(
            (
                (faturamento_liquido - faturamento_mes_anterior)
                / nullif(faturamento_mes_anterior, 0)
            ) * 100,
            2
        ) as variacao_percentual
    from comparacao_mensal
    where faturamento_mes_anterior is not null
)

select *
from analise_quedas
where variacao_absoluta < 0
order by variacao_absoluta asc
limit 20



-- ranking de quedas por categoria


with devolucoes_por_item as (
    select
        id_item_venda,
        sum(valor_reembolsado) as total_reembolsado
    from devolucoes
    group by id_item_venda
),

faturamento_mensal as (
    select
        date_trunc('month', v.data_venda) as mes,
        p.categoria,
        sum(
            (v.quantidade * v.preco_unitario)
            - v.desconto_total_item
            - coalesce(d.total_reembolsado, 0)
        ) as faturamento_liquido
    from vendas as v
    join produtos as p
        on v.id_produto = p.id_produto
    left join devolucoes_por_item as d
        on v.id_item_venda = d.id_item_venda
    group by
        date_trunc('month', v.data_venda),
        p.categoria
),

comparacao_mensal as (
    select
        mes,
        categoria,
        faturamento_liquido,
        lag(faturamento_liquido) over (
            partition by categoria
            order by mes
        ) as faturamento_mes_anterior
    from faturamento_mensal
),

analise_quedas as (
    select
        mes,
        categoria,
        round(faturamento_liquido, 2) as faturamento_liquido,
        round(faturamento_mes_anterior, 2) as faturamento_mes_anterior,
        round(
            faturamento_liquido - faturamento_mes_anterior,
            2
        ) as variacao_absoluta,
        round(
            (
                (faturamento_liquido - faturamento_mes_anterior)
                / nullif(faturamento_mes_anterior, 0)
            ) * 100,
            2
        ) as variacao_percentual
    from comparacao_mensal
    where faturamento_mes_anterior is not null
)

select *
from analise_quedas
where variacao_absoluta < 0
order by variacao_absoluta asc
limit 20


-- Próxima consulta: ranking por produto


with devolucoes_por_item as (
    select
        id_item_venda,
        sum(valor_reembolsado) as total_reembolsado
    from devolucoes
    group by id_item_venda
),

faturamento_mensal as (
    select
        date_trunc('month', v.data_venda) as mes,
        p.id_produto,
        p.nome_produto,
        p.categoria,
        sum(
            (v.quantidade * v.preco_unitario)
            - v.desconto_total_item
            - coalesce(d.total_reembolsado, 0)
        ) as faturamento_liquido
    from vendas as v
    join produtos as p
        on v.id_produto = p.id_produto
    left join devolucoes_por_item as d
        on v.id_item_venda = d.id_item_venda
    group by
        date_trunc('month', v.data_venda),
        p.id_produto,
        p.nome_produto,
        p.categoria
),

comparacao_mensal as (
    select
        mes,
        id_produto,
        nome_produto,
        categoria,
        faturamento_liquido,
        lag(faturamento_liquido) over (
            partition by id_produto
            order by mes
        ) as faturamento_mes_anterior
    from faturamento_mensal
),

analise_quedas as (
    select
        mes,
        id_produto,
        nome_produto,
        categoria,
        round(faturamento_liquido, 2) as faturamento_liquido,
        round(faturamento_mes_anterior, 2) as faturamento_mes_anterior,
        round(
            faturamento_liquido - faturamento_mes_anterior,
            2
        ) as variacao_absoluta,
        round(
            (
                (faturamento_liquido - faturamento_mes_anterior)
                / nullif(faturamento_mes_anterior, 0)
            ) * 100,
            2
        ) as variacao_percentual
    from comparacao_mensal
    where faturamento_mes_anterior is not null
)

select *
from analise_quedas
where variacao_absoluta < 0
order by variacao_absoluta asc
limit 20


-- evolução dos indicadores por produto


with devolucoes_por_item as (
    select
        id_item_venda,
        sum(valor_reembolsado) as total_reembolsado,
        sum(quantidade_devolvida) as total_devolvido
    from devolucoes
    group by id_item_venda
),

indicadores_mensais as (
    select
        date_trunc('month', v.data_venda) as mes,
        p.id_produto,
        p.nome_produto,
        sum(v.quantidade) as quantidade_vendida,
        sum(v.quantidade * v.preco_unitario) as valor_bruto,
        sum(v.desconto_total_item) as total_descontos,
        sum(coalesce(d.total_reembolsado, 0)) as total_reembolsado,
        sum(coalesce(d.total_devolvido, 0)) as quantidade_devolvida,
        sum(
            (v.quantidade * v.preco_unitario)
            - v.desconto_total_item
            - coalesce(d.total_reembolsado, 0)
        ) as faturamento_liquido,
        sum(v.quantidade * v.preco_unitario)
            / nullif(sum(v.quantidade), 0) as preco_medio
    from vendas as v
    join produtos as p
        on v.id_produto = p.id_produto
    left join devolucoes_por_item as d
        on v.id_item_venda = d.id_item_venda
    where p.id_produto in (133, 137, 152, 153, 154)
    group by
        date_trunc('month', v.data_venda),
        p.id_produto,
        p.nome_produto
),

comparacao as (
    select
        *,
        lag(quantidade_vendida) over (
            partition by id_produto order by mes
        ) as quantidade_mes_anterior,

        lag(preco_medio) over (
            partition by id_produto order by mes
        ) as preco_medio_mes_anterior,

        lag(total_descontos) over (
            partition by id_produto order by mes
        ) as descontos_mes_anterior,

        lag(total_reembolsado) over (
            partition by id_produto order by mes
        ) as reembolso_mes_anterior,

        lag(faturamento_liquido) over (
            partition by id_produto order by mes
        ) as faturamento_mes_anterior
    from indicadores_mensais
)

select
    mes,
    id_produto,
    nome_produto,
    quantidade_vendida,
    quantidade_mes_anterior,
    round(preco_medio, 2) as preco_medio,
    round(preco_medio_mes_anterior, 2) as preco_medio_mes_anterior,
    round(total_descontos, 2) as total_descontos,
    round(descontos_mes_anterior, 2) as descontos_mes_anterior,
    round(total_reembolsado, 2) as total_reembolsado,
    round(reembolso_mes_anterior, 2) as reembolso_mes_anterior,
    round(faturamento_liquido, 2) as faturamento_liquido,
    round(faturamento_mes_anterior, 2) as faturamento_mes_anterior
from comparacao
order by id_produto, mes



--##############################################################################################################################
--#################################################### CRIANDO VIEWS #########################################################
--##############################################################################################################################


--CRIAÇÃO DE VIEW PARA A FATO_VENDAS



create or replace view vw_fato_vendas as

with devolucoes_por_item as (
    select
        id_item_venda,
        sum(quantidade_devolvida) as quantidade_devolvida,
        sum(valor_reembolsado) as valor_reembolsado,
        sum(quantidade_reintegrada_estoque) as quantidade_reintegrada
    from devolucoes
    group by id_item_venda
),

vendas_calculadas as (
    select
        v.id_item_venda,
        v.id_venda,
        v.data_venda,
        v.id_produto,
        v.id_loja,
        v.id_cliente,
        v.id_vendedor,
        v.quantidade,
        v.preco_unitario,
        v.desconto_total_item,
        v.custo_unitario_historico,

        coalesce(d.quantidade_devolvida, 0) as quantidade_devolvida,
        coalesce(d.valor_reembolsado, 0) as valor_reembolsado,
        coalesce(d.quantidade_reintegrada, 0) as quantidade_reintegrada,

        v.quantidade * v.preco_unitario as valor_bruto,

        v.quantidade * v.preco_unitario
            - v.desconto_total_item as valor_apos_desconto,

        v.quantidade * v.preco_unitario
            - v.desconto_total_item
            - coalesce(d.valor_reembolsado, 0) as faturamento_liquido,

        v.quantidade * v.custo_unitario_historico as custo_original,

        coalesce(d.quantidade_reintegrada, 0)
            * v.custo_unitario_historico as custo_revertido,

        (v.quantidade - coalesce(d.quantidade_reintegrada, 0))
            * v.custo_unitario_historico as custo_reconhecido

    from vendas v
    left join devolucoes_por_item d
        on v.id_item_venda = d.id_item_venda
)

select
    *,
    faturamento_liquido - custo_reconhecido as lucro_bruto,

    (faturamento_liquido - custo_reconhecido)
        / nullif(faturamento_liquido, 0) * 100 as margem_bruta

from vendas_calculadas


select count(*)
from vw_fato_vendas


-- cálculos financeiros:

select
    sum(valor_bruto) as valor_bruto,
    sum(desconto_total_item) as descontos,
    sum(valor_reembolsado) as reembolsos,
    sum(faturamento_liquido) as faturamento_liquido,
    sum(custo_reconhecido) as custo_reconhecido,
    sum(lucro_bruto) as lucro_bruto
from vw_fato_vendas

-- margem bruta

select
    sum(lucro_bruto) / sum(faturamento_liquido) * 100 as margem_bruta
from vw_fato_vendas


-- CRIANDO VIEW PARA A DIMENSAO PRODUTOS:


create or replace view vw_dim_produtos as

select
    id_produto,
    nome_produto,
    categoria,
    subcategoria,
    preco_lista_atual
from produtos

select *
from vw_dim_produtos


-- CRIANDO VIEW PARA DIMENSAO LOJAS:


create or replace view vw_dim_lojas as

select
    id_loja,
    estado,
    regiao,
    data_abertura
from lojas

select count(*)
from vw_dim_lojas


-- CRIANDO VIEW PARA DIMENSAO CLIENTES:



create or replace view vw_dim_clientes as

select
    id_cliente,
    segmento_cliente,
    data_cadastro,
    tipo_cliente
from clientes

select count(*)
from vw_dim_clientes


-- CRIANDO VIEW PARA DIMENSAO VENDEDORES


create or replace view vw_dim_vendedores as

select
    id_vendedor,
    id_loja,
    equipe,
    data_admissao
from vendedores

select count(*)
from vw_dim_vendedores


-- VALIDANDO TODAS AS VIEWS:


select 'vw_fato_vendas' as view_nome, count(*) as total_registros
from vw_fato_vendas

union all

select 'vw_dim_produtos', count(*)
from vw_dim_produtos

union all

select 'vw_dim_lojas', count(*)
from vw_dim_lojas

union all

select 'vw_dim_clientes', count(*)
from vw_dim_clientes

union all

select 'vw_dim_vendedores', count(*)
from vw_dim_vendedores



select
    'produtos' as dimensao,
    count(*) as total_registros,
    count(distinct id_produto) as ids_unicos
from vw_dim_produtos

union all

select
    'lojas',
    count(*),
    count(distinct id_loja)
from vw_dim_lojas

union all

select
    'clientes',
    count(*),
    count(distinct id_cliente)
from vw_dim_clientes

union all

select
    'vendedores',
    count(*),
    count(distinct id_vendedor)
from vw_dim_vendedores



select
    table_name,
    column_name,
    data_type,
    udt_name,
    is_nullable
from information_schema.columns
where table_schema = 'public'
    and (
        (table_name = 'vw_fato_vendas' and column_name in (
            'id_produto',
            'id_loja',
            'id_cliente',
            'id_vendedor'
        ))
        or
        (table_name = 'vw_dim_produtos' and column_name = 'id_produto')
        or
        (table_name = 'vw_dim_lojas' and column_name = 'id_loja')
        or
        (table_name = 'vw_dim_clientes' and column_name = 'id_cliente')
        or
        (table_name = 'vw_dim_vendedores' and column_name = 'id_vendedor')
    )
order by column_name, table_name



select
    'fato - produto' as verificacao,
    count(*) filter (where id_produto is null) as ids_nulos
from vw_fato_vendas

union all

select
    'fato - loja',
    count(*) filter (where id_loja is null)
from vw_fato_vendas

union all

select
    'fato - cliente',
    count(*) filter (where id_cliente is null)
from vw_fato_vendas

union all

select
    'fato - vendedor',
    count(*) filter (where id_vendedor is null)
from vw_fato_vendas

union all

select
    'dimensoes',
    (
        select count(*) from vw_dim_produtos where id_produto is null
    ) +
    (
        select count(*) from vw_dim_lojas where id_loja is null
    ) +
    (
        select count(*) from vw_dim_clientes where id_cliente is null
    ) +
    (
        select count(*) from vw_dim_vendedores where id_vendedor is null
    )
























































