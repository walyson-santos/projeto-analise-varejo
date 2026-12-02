import pandas as pd
import os 

# print(os.listdir("C:/Users/walys/Downloads/Projetos Pessoais/projeto1_varejo_dados/dados/"))
# Caminho ate o arquivo de vendas
caminho_vendas = "C:/Users/walys/Downloads/Projetos Pessoais/projeto1_varejo_dados/dados/vendas.csv"

# Leitura do arquivo CSV
vendas = pd.read_csv(caminho_vendas)
##################### PRIMEIROS TRATAMENTOS NA TABELA DE VENDAS ###############################

# # Mostrar as 5 primeiras linhas
# # print(vendas)

# # print("\nDimensões da tabela:")
# # print(vendas.shape)

# # print("\nColunas disponíveis:")
# print(vendas.columns)

# # print("\nInformações da tabela:")
# vendas.info()

# # # Verificar valores ausentes
# # print("\nValores ausentes por coluna:")
# # print(vendas.isnull().sum())

# # # Verificar registros duplicados
# # print("\nQuantidade de linhas duplicadas:")
# # print(vendas.duplicated().sum())

# # # Verificar IDs de itens de venda duplicados
# # print("\nIDs de itens de venda duplicados:")
# # print(vendas["id_item_venda"].duplicated().sum())

# # # Estatísticas das colunas numéricas
# # print("\nEstatísticas dos dados numéricos:")
# print("\nQuantidades menores ou iguais a zero:")
# print((vendas["quantidade"] < 0).sum())

# # Verificar preços inválidos
# print("\nPreços menores ou iguais a zero:")
# print((vendas["preco_unitario"] <= 0).sum())

# # Verificar descontos negativos
# print("\nDescontos negativos:")
# print((vendas["desconto_total_item"] < 0).sum())

# # Verificar descontos superiores ao valor bruto do item
# valor_bruto = vendas["quantidade"] * vendas["preco_unitario"]

# # Verificar descontos superiores ao valor bruto do item
# print((vendas["desconto_total_item"] > valor_bruto).sum())

# # Verificar custos negativos
# print("\nCustos negativos:")
# print((vendas["custo_unitario_historico"] < 0).sum())


# VALIDANDO DATAS


# #Verificar o tipo de dado
# print("\nTipo da coluna data_venda:")
# print((vendas["data_venda"]).dtype)

# # Verificar a menor e a maior data
# print("\nPeríodo das vendas:")
# print("Data inial:", vendas["data_venda"].min())
# print("Data final:", vendas["data_venda"].max())

# # Verificar datas fora do período estabelecido
# fora_do_periodo = (

#     (vendas["data_venda"] < "2023-01-01") |
#     (vendas["data_venda"] > "2025-12-31")
# )

# print("\nVendas fora do período:")
# print(fora_do_periodo.sum())



##################### PRIMEIROS TRATAMENTOS NA TABELA DE PRODUTOS  ###############################


caminho_produtos = "C:/Users/walys/Downloads/Projetos Pessoais/projeto1_varejo_dados/dados/produtos.csv"
produtos = pd.read_csv(caminho_produtos)


caminho_produtos_tratados = "C:/Users/walys/Downloads/Projetos Pessoais/projeto1_varejo_dados/dados/produtos_tratados.csv"
produtos_tratados = pd.read_csv(caminho_produtos_tratados)

# print(produtos.shape)
# print(produtos.columns)
# print(produtos.info)
# print("Nulos")
# print(produtos.isnull().sum())
# print(produtos.duplicated().sum())
# print(produtos["id_produto"].duplicated().sum())
# print((produtos["preco_lista_atual"] <= 0).sum())
# produtos["subcategoria"] = produtos["subcategoria"].str.strip()
# print(produtos["subcategoria"].str.lower().str.strip().unique())

# print(produtos.drop_duplicates(subset=["categoria","subcategoria"]))
# subcategori_por_categoria = produtos.groupby(['subcategoria'])['categoria'].nunique() 
# print(subcategori_por_categoria[subcategori_por_categoria > 1])

# print(subcategori_por_categoria.value_counts())

# subcategorias = ['Bebida', 'Condicionador', 'Creme', 'Escova', 'Jogo', 'Shampoo']
# condicao = produtos.isin(subcategorias)
# produtos_filtrados = produtos[condicao]
# resultado = produtos_filtrados[['categoria','subcategoria']].drop_duplicates()


# print(
#      produtos.loc[
#         produtos["subcategoria"].isin(
#             ["Bebida", "Condicionador", "Creme", "Escova", "Jogo", "Shampoo"]
#         ),
#         ["nome_produto", "categoria", "subcategoria"]
#     ].sort_values(by=["subcategoria", "categoria"])
#  )

# condicao = (
#     (produtos['nome_produto'] == 'Ades - Bebida de soja 1 L') &
#     (produtos['subcategoria'] == 'Bebida')
# )
# produtos.loc[condicao, 'categoria'] = "Bebidas"

# condicao = (
#     (produtos['nome_produto'] == 'Pantene - Condicionador 175 ml') &
#     (produtos['categoria'] == 'Higiene pessoal')
# )
# produtos.loc[condicao, 'categoria'] = "Cuidados com cabelos"

# condicao = (
#     (produtos['nome_produto'] == "Johnson's - Shampoo infantil 200 ml") &
#     (produtos['categoria'] == 'Higiene pessoal')
# )
# produtos.loc[condicao, 'categoria'] = "Cuidados com cabelos"


# print(
#     produtos.loc[
#         produtos["nome_produto"].isin([
#             "Ades - Bebida de soja 1 L",
#             "Pantene - Condicionador 175 ml",
#             "Johnson's - Shampoo infantil 200 ml"
#         ]),
#         ["nome_produto", "categoria", "subcategoria"]
#     ]
# )

# SALVANDO ESSAS ALTERAÇÕES NO CSV ORIGINAL
#produtos.to_csv('C:/Users/walys/Downloads/Projetos Pessoais/projeto1_varejo_dados/dados/produtos_tratados.csv', index=False)


##################### PRIMEIROS TRATAMENTOS NA TABELA DE LOJAS  ###############################


lojas = pd.read_csv(
    "C:/Users/walys/Downloads/Projetos Pessoais/projeto1_varejo_dados/dados/lojas.csv",
    parse_dates=['data_abertura']
)
# print(lojas.shape)
# print("shape---------------")
# print(lojas.columns)
# print("columns -----------------")
# print(lojas.info())
# print("info------------")

# print(lojas[['cidade', 'estado', 'regiao']].drop_duplicates().sort_values(['estado', 'cidade']))
# print(lojas['data_abertura'].min())
# print(lojas['data_abertura'].max())


##################### PRIMEIROS TRATAMENTOS NA TABELA DE CLIENTES ###############################

# caminho = 'C:/Users/walys/Downloads/Projetos Pessoais/projeto1_varejo_dados/dados/clientes.csv'
# clientes = pd.read_csv(caminho)
# print(clientes.shape)
# print(clientes.columns)
# print(clientes.info())
# print(clientes.isnull().sum())
# print(clientes.duplicated().sum())
# print(clientes['id_cliente'].duplicated().sum())
# print(clientes['data_cadastro'].min())
# print(clientes['data_cadastro'].max())
# print(clientes['segmento_cliente'].value_counts())
# print(clientes['tipo_cliente'].value_counts())
# clientes['data_cadastro'] = pd.to_datetime(clientes['data_cadastro'])
# clientes.info()



##################### PRIMEIROS TRATAMENTOS NA TABELA DE VENDEDORES ###############################

caminho_vendedores = 'C:/Users/walys/Downloads/Projetos Pessoais/projeto1_varejo_dados/dados/vendedores.csv'
vendedores = pd.read_csv(caminho_vendedores)

# print(vendedores.shape)
# print(vendedores.columns)
# print(vendedores.isnull().sum())
# print(vendedores.duplicated().sum())
# print(vendedores['id_vendedor'].duplicated().sum())
# print(vendedores['data_admissao'].max())
# print(vendedores['data_admissao'].min())
# print(vendedores.info())

# vendedores['data_admissao'] = pd.to_datetime(vendedores['data_admissao'])
# print(vendedores[['nome_vendedor', 'equipe']].value_counts())

# print(vendedores['id_loja'].isin(lojas['id_loja']))
# print(vendedores['equipe'].value_counts())
# print(vendedores['id_loja'].value_counts())

##################### PRIMEIROS TRATAMENTOS NA TABELA DE DEVOLUCOES ###############################

caminho_devolucoes = 'C:/Users/walys/Downloads/Projetos Pessoais/projeto1_varejo_dados/dados/devolucoes.csv'
devolucoes = pd.read_csv(caminho_devolucoes)

# print(devolucoes.shape)
# print(devolucoes.columns)
# print(devolucoes.info())
# print(devolucoes.isnull().sum())
# print(devolucoes.duplicated().sum())
# print(devolucoes['id_devolucao'].duplicated().sum())
# print(devolucoes['id_item_venda'].isin(vendas['id_item_venda']))
# condicao = ~devolucoes['id_item_venda'].isin(vendas['id_item_venda'])
# print(devolucoes[condicao])
# devolucoes['data_devolucao'] = pd.to_datetime(devolucoes['data_devolucao'])
# print(devolucoes.info())
# print(devolucoes['data_devolucao'].min())
# print(devolucoes['data_devolucao'].max())
# condicao = devolucoes['quantidade_reintegrada_estoque'] < 0
# print(devolucoes[condicao])

# condicao = devolucoes['quantidade_reintegrada_estoque'] > devolucoes['quantidade_devolvida']
# print(devolucoes[condicao])

# condicao = devolucoes['valor_reembolsado'] < 0
# print(devolucoes[condicao])

#print(devolucoes['motivo_devolucao'].value_counts())

# devolucoes_vendas = devolucoes.merge(
#     vendas[['id_item_venda', 'quantidade']],
#     on='id_item_venda',
#     how='left'
# )

# print(devolucoes_vendas.head())
# condicao = devolucoes_vendas['quantidade_devolvida'] > devolucoes_vendas['quantidade']
# print(devolucoes_vendas[condicao])


############################################################################################################################
##################### TRATAMENTO EXCEPCIONAL DE DADOS, ACHANDO E RESOLVENDO INCONSISTENCIAS ################################
############################################################################################################################


# primeira_venda = vendas.groupby('id_loja')['data_venda'].min()
# print(primeira_venda)

# primeira_venda = primeira_venda.reset_index()

# lojas_validacao = lojas.merge(
#     primeira_venda,
#     on = 'id_loja',
#     how= 'left'
# )

# print(lojas_validacao)

# condicao = lojas_validacao['data_venda'] < lojas_validacao['data_abertura']
# print(lojas_validacao[condicao])

# vendas_lojas = vendas.merge(
#     lojas[['id_loja', 'data_abertura']],
#     on= 'id_loja',
#     how= 'left'
# )
# #print(vendas_lojas.shape)
# condicao = vendas_lojas['data_venda'] < vendas_lojas['data_abertura']
# #print(vendas_lojas[condicao])

# resumo = vendas_lojas[condicao].groupby('id_loja')['data_venda'].agg(['count', 'min', 'max'])
# #print(resumo)

# vendas_invalidas = vendas_lojas[condicao].copy()
# #print(vendas_invalidas.shape)

# condicao_dev = devolucoes['id_item_venda'].isin(vendas_invalidas['id_item_venda'])
# devolucoes_vinculadas = devolucoes[condicao_dev]
# #print(devolucoes_vinculadas.shape)

# # vendas_tratadas = vendas[
# #     ~vendas['id_item_venda'].isin(vendas_invalidas['id_item_venda'])
# # ].copy()

# devolucoes_tratadas = devolucoes[
#     ~devolucoes['id_item_venda'].isin(vendas_invalidas['id_item_venda'])
# ].copy()
# print(devolucoes_tratadas.shape)


# devolucoes_tratadas.to_csv("C:/Users/walys/Downloads/Projetos Pessoais/projeto1_varejo_dados/dados/devolucoes_tratadas.csv", index=False)

# print(pd.read_csv("C:/Users/walys/Downloads/Projetos Pessoais/projeto1_varejo_dados/dados/vendas_tratadas.csv").shape)
# print(pd.read_csv("C:/Users/walys/Downloads/Projetos Pessoais/projeto1_varejo_dados/dados/devolucoes_tratadas.csv").shape)


##################### PRIMEIROS TRATAMENTOS NA TABELA DE VENDAS TRATADAS ###############################
caminho_clientes = "C:/Users/walys/Downloads/Projetos Pessoais/projeto1_varejo_dados/dados/clientes.csv"
clientes = pd.read_csv(caminho_clientes)

caminha_vendas_tratadas = "C:/Users/walys/Downloads/Projetos Pessoais/projeto1_varejo_dados/dados/vendas_tratadas.csv"
vendas_tratadas = pd.read_csv(caminha_vendas_tratadas)

caminha_devolucoes_tratadas = "C:/Users/walys/Downloads/Projetos Pessoais/projeto1_varejo_dados/dados/devolucoes_tratadas.csv"
devolucoes_tratadas = pd.read_csv(caminha_devolucoes_tratadas)

# condicao = ~devolucoes_tratadas['id_item_venda'].isin(vendas_tratadas['id_item_venda'])
# print(devolucoes_tratadas[condicao])

vendas_clientes = vendas_tratadas.merge(
    clientes[['id_cliente', 'data_cadastro']],
    on= 'id_cliente',
    how='left'
)

#condicao = vendas_clientes['data_venda'] < vendas_clientes['data_cadastro']
#print(vendas_clientes[condicao])

vendas_vendedores = vendas_tratadas.merge(
    vendedores[['id_vendedor', 'data_admissao']],
    on= 'id_vendedor',
    how= 'left'
)
condicao = vendas_vendedores['data_venda'] < vendas_vendedores['data_admissao']
# print(vendas_vendedores[condicao])

# print(produtos_tratados.columns.tolist())
# print(lojas.columns.tolist())
# print(clientes.columns.tolist())
# print(vendedores.columns.tolist())
# print(vendas_tratadas.columns.tolist())
# print(devolucoes_tratadas.columns.tolist())

custo_total = (
    vendas_tratadas['quantidade'] *
    vendas_tratadas['custo_unitario_historico']
).sum()

valor_bruto_total = (
    vendas_tratadas['quantidade'] *
    vendas_tratadas['preco_unitario']
).sum()

descontos_totais = (
    vendas_tratadas['desconto_total_item'].sum()
)

reembolso = (
    devolucoes_tratadas['valor_reembolsado'].sum()
)

custo_revertido = devolucoes_tratadas.merge(
    vendas_tratadas,
    on= 'id_item_venda',
    how='left',

)

custo_revertido_total = (
    custo_revertido['quantidade_reintegrada_estoque'] *
    custo_revertido['custo_unitario_historico']

).sum()

# print(custo_total)
# print(valor_bruto_total) 
# print(descontos_totais)
# print(reembolso)
# print(custo_revertido_total) 

