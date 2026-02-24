#language: pt

Funcionalidade: Finalização de Cadastro no Checkout
  Como cliente da EBAC-SHOP
  Quero concluir meu cadastro
  Para finalizar minha compra

  Contexto:
    Dado que estou na tela de checkout

  Cenário: Cadastro com todos os campos obrigatórios preenchidos
    Quando preencho todos os campos obrigatórios marcados com asterisco
    E informo um e-mail com formato válido
    E clico no botão "Finalizar Cadastro"
    Então o cadastro deve ser concluído com sucesso

  Esquema do Cenário: Validação de formato de e-mail
    Quando preencho todos os campos obrigatórios
    E informo o e-mail "<email>"
    E clico no botão "Finalizar" "<Cadastro>"
    Então o sistema deve exibir mensagem de erro "<mensagem>"

    Exemplos:
      | email             | mensagem                        |
      | cliente@email.com | cadastro concluído com sucesso  |
      | clienteemail.com  | formato de e-mail inválido      |
      | cliente@.com      | formato de e-mail inválido      |
      | @email.com        | formato de e-mail inválido      |

  Cenário: Tentativa de cadastro com campos obrigatórios vazios
    Quando clico no botão "Finalizar Cadastro" sem preencher os campos obrigatórios
    Então o sistema deve exibir mensagem de alerta informando campos obrigatórios não preenchidos.




