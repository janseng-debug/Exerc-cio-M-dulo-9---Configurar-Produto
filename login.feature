#language: pt

Funcionalidade: Login na plataforma
  Como cliente da EBAC-SHOP
  Quero fazer o login na plataforma
  Para visualizar meus pedidos

  Contexto: 
    Dado que estou na página de login da EBAC-SHOP

  Cenário: Login com dados válidos
    Quando informo usuário e senha válidos
    E clico no botão "<Entrar>"
    Então devo ser direcionado para a tela de checkout

  Cenário: Login com usuário inválido
    Quando informo um usuário inválido
    E informo uma senha válida
    E clico no botão "<Entrar>"
    Então o sistema deve exibir a mensagem "Usuário ou senha inválidos"

  Cenário: Login com senha inválida
    Quando informo um usuário válido
    E informo uma senha inválida
    E clico no botão "<Entrar>"
    Então o sistema deve exibir a mensagem "<Usuário ou senha inválidos>"