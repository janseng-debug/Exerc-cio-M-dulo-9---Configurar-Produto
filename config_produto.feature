# language: pt

Funcionalidade: Configuração de Produto
  Como cliente da EBAC-SHOP
  Quero configurar meu produto de acordo com meu tamanho e gosto
  E escolher a quantidade
  Para depois inserir no carrinho

  Contexto:
    Dado que estou na página de um produto disponível para compra

  Cenário: Selecionar produto com todas as opções obrigatórias
    Quando seleciono a cor do produto
    E seleciono o tamanho do produto
    E seleciono a quantidade desejada
    E clico no botão "<Adicionar ao carrinho>"
    Então o produto deve ser adicionado ao carrinho com sucesso

  Cenário: Tentar adicionar produto sem selecionar opções obrigatórias
    Quando clico no botão "Adicionar ao carrinho" sem preencher cor, tamanho ou quantidade
    Então o sistema deve exibir mensagem informando que cor, tamanho e quantidade são obrigatórios

  Esquema do Cenário: Validar limite máximo de produtos por venda
    Quando seleciono a quantidade "<quantidade>"
    E clico no botão "<Adicionar ao carrinho>"
    Então o sistema deve exibir "<resultado>"

    Exemplos:
      | quantidade | resultado                                            |
      | 5          | produto adicionado ao carrinho com sucesso          |
      | 10         | produto adicionado ao carrinho com sucesso          |
      | 11         | quantidade máxima permitida por venda é 10 produtos |

  Cenário: Limpar configurações do produto
    Dado que selecionei cor, tamanho e quantidade
    Quando clico no botão "Limpar"
    Então o sistema deve retornar o produto ao seu estado original

