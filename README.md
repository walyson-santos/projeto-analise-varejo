# Projeto 1 — Análise de Varejo: Investigação da Queda de Faturamento

## 1. Sobre o projeto

Projeto de análise de dados desenvolvido com o objetivo de investigar o desempenho de uma operação de varejo, identificar padrões de faturamento, analisar a rentabilidade e localizar possíveis pontos de atenção relacionados a produtos, categorias e lojas.

A proposta foi transformar dados transacionais em informações relevantes para apoiar a tomada de decisão, utilizando Python, Pandas, PostgreSQL e Power BI.

O projeto contempla desde a exploração e preparação dos dados até a modelagem relacional, consultas SQL, construção de indicadores e desenvolvimento de um dashboard executivo.

**Período analisado:** janeiro de 2023 a dezembro de 2025.

## 2. Objetivos

- Investigar o comportamento do faturamento ao longo do tempo.
- Identificar produtos e categorias com maior participação no faturamento.
- Analisar lojas e estados com desempenho abaixo do esperado.
- Avaliar lucro bruto e margem bruta.
- Comparar o desempenho mensal com o mês anterior.
- Transformar os resultados em recomendações de negócio.

## 3. Tecnologias utilizadas

| Tecnologia | Aplicação |
|---|---|
| Python | Exploração e preparação dos dados |
| Pandas | Manipulação e tratamento dos dados |
| PostgreSQL | Armazenamento, modelagem e consultas SQL |
| SQL | Validação, relacionamentos e análise dos dados |
| Power BI | Indicadores, visualizações e dashboard |

## 4. Etapas do projeto

### 4.1. Exploração e preparação dos dados

Utilização de Python e Pandas para explorar as bases, verificar inconsistências, analisar valores ausentes, identificar duplicidades e preparar os dados para as próximas etapas.

Durante a validação das vendas, foram identificados registros anteriores à data de abertura de determinadas lojas. Esses registros foram excluídos da base tratada.

- Registros iniciais de vendas: 60.000.
- Registros válidos após o tratamento: 57.650.

Também foram preparadas bases tratadas de produtos e devoluções.

### 4.2. Modelagem e análise com PostgreSQL

As bases foram carregadas no PostgreSQL e organizadas por meio de relacionamentos entre as entidades do projeto.

Foram utilizadas consultas SQL para validar os dados, relacionar as tabelas, consolidar informações financeiras e construir visões utilizadas posteriormente no Power BI.

Um cuidado importante foi agregar as devoluções por item de venda antes de realizar os relacionamentos, evitando a multiplicação de registros e a distorção dos indicadores financeiros.

### 4.3. Desenvolvimento do dashboard

O Power BI foi utilizado para desenvolver um dashboard executivo dividido em três páginas:

- **Visão Geral Executiva:** indicadores financeiros, evolução do faturamento e desempenho por estado.
- **Produtos e Categorias:** análise de faturamento, margem e variações de desempenho dos produtos.
- **Desempenho das Lojas:** comparação do faturamento e identificação das lojas com maiores quedas.

O objetivo foi apresentar informações de maneira direta, permitindo explorar os resultados por diferentes períodos e dimensões.

## 5. Resultados financeiros

Os resultados consolidados do período de janeiro de 2023 a dezembro de 2025 foram:

| Indicador | Resultado |
|---|---:|
| Faturamento bruto | R$ 10.114.495,23 |
| Descontos | R$ 255.172,72 |
| Reembolsos | R$ 342.860,49 |
| Faturamento líquido | R$ 9.516.462,02 |
| Custo reconhecido | R$ 6.726.065,46 |
| Lucro bruto | R$ 2.790.396,56 |
| Margem bruta | 29,32% |

## 6. Regras de negócio

Para garantir consistência nos indicadores, foram definidas as seguintes regras:

- **Valor bruto do item:** quantidade multiplicada pelo preço unitário.
- **Faturamento após descontos:** valor bruto do item menos o desconto total.
- **Faturamento líquido:** faturamento após descontos menos o valor reembolsado.
- **Custo histórico:** utilização do custo unitário registrado no momento da venda.
- **Custo reconhecido após devoluções:** considera o custo dos itens mantidos vendidos e das unidades devolvidas que não foram reintegradas ao estoque.
- **Lucro bruto:** faturamento líquido menos o custo reconhecido.
- **Margem bruta:** lucro bruto dividido pelo faturamento líquido.
- **Comparação temporal:** comparação do mês atual com o mês anterior.
- **Data de referência:** data da venda.

Quando o faturamento líquido for zero, a margem deve permanecer indefinida (BLANK/NULL), e não ser apresentada como zero.

## 7. Modelo relacional

O projeto utiliza os seguintes relacionamentos:

- `produtos.id_produto` → `vendas.id_produto`
- `lojas.id_loja` → `vendas.id_loja`
- `clientes.id_cliente` → `vendas.id_cliente`
- `vendedores.id_vendedor` → `vendas.id_vendedor`
- `lojas.id_loja` → `vendedores.id_loja`
- `vendas.id_item_venda` → `devolucoes.id_item_venda`

Os relacionamentos foram estruturados considerando as chaves primárias e estrangeiras de cada tabela.

## 8. Recomendações de negócio

A análise permite estruturar algumas frentes de investigação e acompanhamento:

- **Produtos:** acompanhar os produtos com maiores quedas de faturamento e investigar possíveis fatores como disponibilidade, preço e comportamento da demanda.
- **Lojas:** investigar unidades com retração de faturamento e comparar seus resultados com outras lojas.
- **Categorias:** acompanhar a participação de cada categoria para identificar oportunidades de crescimento e possíveis concentrações de receita.
- **Rentabilidade:** avaliar o impacto de descontos e devoluções sobre o lucro e a margem bruta.

Essas recomendações representam pontos de investigação e ação. Os dados de faturamento, isoladamente, não permitem determinar as causas de uma queda.

## 9. Estrutura do projeto

```text
projeto1_varejo_dados/
│
├── dados/
│   ├── vendas.csv
│   ├── vendas_tratadas.csv
│   ├── produtos.csv
│   ├── produtos_tratados.csv
│   ├── lojas.csv
│   ├── clientes.csv
│   ├── vendedores.csv
│   ├── devolucoes.csv
│   └── devolucoes_tratadas.csv
│
├── python/
│   └── 01_exploracao.py
│
├── sql/
│   └── 01_validacao.sql
│
├── power bi/
│   ├── arquivo_dashboard.pbix
│   └── imagens/
│
├── README.md
└── .gitignore
```

## 10. Bases de dados

O projeto utiliza dados simulados, com transações, clientes, lojas e vendedores fictícios.

| Base | Registros |
|---|---:|
| Vendas originais | 60.000 |
| Vendas tratadas | 57.650 |
| Produtos | 200 |
| Lojas | 12 |
| Clientes | 3.000 |
| Vendedores | 48 |
| Devoluções | 1.203 |

As bases originais e tratadas estão disponíveis na pasta `dados`.

As marcas e os nomes dos produtos são reais, mas preços, custos e transações foram simulados e não representam valores históricos reais.

## 11. Observações sobre os dados

- As vendas compreendem o período de 01/01/2023 a 31/12/2025.
- As devoluções podem ocorrer até 30 dias após a venda, com limite global em 30/01/2026.
- `id_venda` identifica a transação e pode se repetir.
- `id_item_venda` identifica cada linha de venda.
- `preco_lista_atual` é apenas uma referência de catálogo e não deve ser utilizado para reconstruir receitas históricas.
- Foi utilizada uma semente fixa na geração dos dados para permitir a reprodução do processo.

## 12. Dashboard

O dashboard foi desenvolvido no Power BI e está dividido em três páginas:

### Página 1 — Visão Geral Executiva

Apresenta os principais indicadores financeiros do varejo, a evolução do faturamento e o desempenho geral da operação.
![Página 1 - Visão Geral Executiva](<power bi/Página 1 - Visão Geral Executiva.png>)

### Página 2 — Produtos e Categorias

Permite analisar o faturamento, a rentabilidade e as variações de desempenho dos produtos e categorias.
![Página 2 - Produtos e Categorias](<power bi/Página 2 -  Produtos e Categorias.png>)

### Página 3 — Desempenho das Lojas

Apresenta uma comparação entre as lojas, destacando o faturamento e as unidades com maiores quedas.
![Página 3 - Desempenho das Lojas](<power bi/Página 3 - Desempenho das Lojas.png>)

O arquivo `.pbix` e as imagens das três páginas estão disponíveis na pasta `power bi`.

## 13. Considerações finais

Este projeto permitiu aplicar conceitos de análise de dados em um cenário de negócio, integrando exploração, tratamento, modelagem relacional, consultas SQL e visualização de indicadores.

Além da construção do dashboard, o trabalho envolveu a definição de regras financeiras, validação da consistência dos dados e interpretação dos resultados para apoiar possíveis decisões gerenciais.

**Projeto desenvolvido para fins de estudo e composição de portfólio na área de Análise de Dados e Business Intelligence.**