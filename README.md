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
- Identificar padrões de devoluções e seus impactos financeiros.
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

Os resultados demonstram que a operação apresentou faturamento líquido superior a R$ 9,5 milhões no período, com lucro bruto de aproximadamente R$ 2,79 milhões.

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

## 8. Análises e recomendações de negócio

As análises realizadas no dashboard permitiram identificar padrões de comportamento, concentrações de faturamento e unidades que merecem acompanhamento gerencial.

### 8.1. Comportamento sazonal do faturamento

Foi identificado um padrão recorrente de crescimento do faturamento entre novembro e dezembro, seguido por uma redução entre dezembro e fevereiro. A recuperação começa a partir de março.

Fevereiro apresenta os menores volumes de vendas no comportamento observado.

**Recomendação:** considerar esse padrão no planejamento comercial, ajustando metas, campanhas e estoques para os períodos de menor faturamento. A sazonalidade deve ser acompanhada nos próximos períodos para verificar se o comportamento se mantém.

### 8.2. Concentração do faturamento em São Paulo

As três lojas localizadas em São Paulo concentram aproximadamente 35,1% do faturamento líquido da rede.

A unidade São Paulo Paulista apresenta o maior faturamento acumulado, com aproximadamente R$ 1,41 milhão.

**Recomendação:** acompanhar a dependência de faturamento do estado, avaliar oportunidades de crescimento nas demais regiões e identificar práticas comerciais que possam ser replicadas em outras unidades.

### 8.3. Desempenho de produtos e categorias

A categoria Eletrônicos apresenta o maior faturamento entre as categorias analisadas.

O Apple iPhone 13 aparece como líder mensal de faturamento em 31 dos 36 meses analisados, indicando forte participação recorrente no resultado.

Outro ponto de atenção é o WD Elements - HD externo 2 TB, que, apesar de ocupar a segunda posição em faturamento acumulado, apareceu entre os produtos com maiores quedas mensais de faturamento em 17 ocasiões.

**Recomendação:**
- Monitorar a participação da categoria Eletrônicos no faturamento total.
- Acompanhar a dependência de produtos líderes.
- Investigar as quedas recorrentes do WD Elements - HD externo 2 TB.
- Avaliar disponibilidade, preços, descontos e comportamento da demanda antes de definir ações comerciais.

### 8.4. Lojas com retração de faturamento

A rede apresentou crescimento de 15,2% em 2024 e 7,3% em 2025. Apesar do crescimento geral, nem todas as unidades acompanharam essa evolução: 10 das 12 lojas cresceram em 2025.

As principais retrações identificadas foram:

| Loja | Variação em 2025 |
|---|---:|
| São Paulo Tatuapé | -13,4% |
| Curitiba Batel | -12,5% |

São Paulo Tatuapé apresentou redução aproximada de R$ 45 mil, enquanto Curitiba Batel registrou queda de aproximadamente R$ 35,2 mil.

Também foram identificadas quedas recorrentes em Campina Centro e São Paulo Tatuapé, que apresentaram retrações em 19 dos 35 meses comparáveis.

**Recomendação:**
- Investigar as categorias e os produtos que mais contribuíram para as retrações.
- Acompanhar a evolução do ticket médio e das devoluções.
- Comparar o desempenho das unidades com lojas de características semelhantes.
- Monitorar mensalmente as unidades que apresentam quedas recorrentes.

### 8.5. Rentabilidade e devoluções

A análise de rentabilidade identificou diferenças relevantes entre as unidades.

| Loja | Indicador de destaque | Resultado |
|---|---|---:|
| BH Centro | Maior margem bruta | 30,80% |
| Campina Centro | Menor margem bruta | 26,44% |
| Campina Centro | Maior taxa de reembolso | 7,42% |
| BH Centro | Taxa de reembolso | 2,25% |
| Curitiba Batel | Menor taxa de reembolso | 1,76% |
| Curitiba Centro | Margem bruta | 29,86% |
| Recife Boa Viagem | Margem bruta | 29,82% |

Campina Centro concentra indicadores que merecem atenção: menor faturamento acumulado, menor média mensal, menor margem bruta e maior taxa de reembolso.

**Recomendação:**
- Investigar os motivos das devoluções em Campina Centro.
- Avaliar os impactos de descontos e reembolsos sobre a rentabilidade.
- Comparar as práticas de unidades com melhores indicadores.
- Acompanhar a reintegração de produtos devolvidos ao estoque.

### 8.6. Identificação de referências positivas

Algumas unidades apresentam indicadores que podem servir como referência para comparações internas.

- **BH Centro:** maior margem bruta da rede, de 30,80%.
- **Curitiba Centro:** crescimento de 22,7% em 2025, margem bruta de 29,86% e taxa de reintegração de itens devolvidos ao estoque de 55,8%.
- **Recife Boa Viagem:** margem bruta de 29,82%.
- **Curitiba Batel:** menor taxa de reembolso, de 1,76%.

**Recomendação:** investigar quais práticas operacionais e comerciais podem explicar os bons resultados dessas unidades e avaliar a possibilidade de replicá-las em outras lojas.

### 8.7. Priorização das ações gerenciais

Com base nos indicadores identificados, as oportunidades de investigação podem ser organizadas da seguinte forma:

| Prioridade | Unidade ou área | Ação recomendada |
|---|---|---|
| Alta | Campina Centro | Investigar faturamento, margem e devoluções |
| Alta | São Paulo Tatuapé | Investigar retração de faturamento e redução do ticket médio |
| Alta | Curitiba Batel | Investigar retração, principalmente em Eletrônicos e Casa e Cozinha |
| Média | WD Elements - HD externo 2 TB | Investigar quedas recorrentes de faturamento |
| Média | Categoria Eletrônicos | Monitorar concentração de faturamento |
| Média | Planejamento comercial | Considerar o padrão sazonal observado |

As recomendações representam oportunidades de investigação e ação. Os dados disponíveis permitem identificar onde estão as quedas e quais indicadores merecem atenção, mas não determinam isoladamente suas causas.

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
│   ├── Dashboard projeto1 varejo.pbix
│   ├── Fundo 1.png
│   ├── Fundo 2.png
│   ├── Fundo 3.png
│   ├── Página 1 - Visão Geral Executiva.png
│   ├── Página 2 - Produtos e Categorias.png
│   └── Página 3 - Desempenho das Lojas.png
│
├── README.md
├── requirements.txt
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

A análise demonstrou que a construção de indicadores não deve ser o objetivo final de um projeto de Business Intelligence. É necessário interpretar os resultados, identificar pontos de atenção e transformar os achados em oportunidades de investigação e recomendações para o negócio.

**Projeto desenvolvido para fins de estudo e composição de portfólio na área de Análise de Dados e Business Intelligence.**