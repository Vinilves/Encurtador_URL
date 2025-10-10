# Encurtador de URL

Sistema de encurtamento de URLs desenvolvido em **Ruby on Rails** com autenticação de usuários.

## Funcionalidades

- Encurtamento de URLs: Transforme URLs longas em links curtos com códigos únicos de 6 caracteres.
- Autenticação de Usuários: Sistema seguro de cadastro e login.
- Gerenciamento Personalizado: Cada usuário gerencia apenas seus próprios links.
- Operações CRUD: Crie, edite e exclua suas URLs encurtadas

## Instalação
**Clone o repositório**
```bash
git clone https://github.com/seu-usuario/encurtador-url.git
cd encurtador-url
```

**Instale as dependências**
```bash
bundle install
```
**Configure o banco de dados**
```bash
rails db:create
rails db:migrate
```

**Execute a aplicação**
```bash
rails server
```

A aplicação estará disponível em: <br>
```bash
http://localhost:3000
```

## Aplicação Prática

Essa aplicação tem como objetivo receber uma URL/link como entrada no programa e gerar um código de 6 caracteres alfanuméricos aleatórios, associando o código gerado a URL que foi salva no banco de dados. 

Na prática, para a utilização dessa aplicação, siga os seguintes passos:

**1. Autenticação**
- **Cadastro:** Crie uma conta com e-mail e senha
- **Login:** Faça login com suas credenciais <br>

Cadastre sua conta com email e senha. Caso já possua uma conta, basta realizar o login.

**2. Navegação**
- **Início:** Página Inicial
- **Minhas URLs:** Gerenciar URLs
- **Sair:** Encerrar Sessão

Após a autenticação, irá ser aberta a tela inicial com uma saudação e um menu de navegação com as opções ('*Início*', '*Minhas URLs*' e '*Sair*').

**3. Criar URL Encurtada**
- **Acesse Minhas URLs**
- **Clique em Nova URL**
- **Insira a URL Original**
- **Clique em Create Link**

Para acessar a criação de URLs, clique no botão *Minhas URLs* para ser redirecionado à tela. Em seguida, já na tela de URLs, clique no botão *Nova URL* para criar uma URL encurtada associada a URL Original. Insira uma URL no campo destinado e clique em *Create Link*.

**3. Usar URL Encurtada**
```bash
http://localhost:3000/Codigo_gerado
```
Com o código criado, basta apenas adicionar ao final do link padrão *http://localhost:3000/* para ser conduzido a URL indicada anteriormente. Por exemplo, se o código é `JleZqSsA`, então ao adicioná-lo no final do link padrão, dessa forma *http://localhost:3000/JleZqSsA*, o usuário será direcionado a página desejada. Além da criação de URL, pode ser feito a edição e exclusão da mesma, por meio dos botões *Editar* e *Deletar*.

## Demonstração
Para uma melhor análise sobre o sistema, irei deixar abaixo um vídeo mostrando como a aplicação funciona:

[Vídeo do Funcionamento da Aplicação](https://drive.google.com/file/d/1fJnawTcR52ju1gSQdPvI2mAaGGVPADQh/view?usp=sharing)

## Tecnologias Usadas

- Linguagem de Programação Ruby
- Framework Rails
- Banco de Dados PostgreSQL
- Gem Devise (Autenticação)

## Licença
Este projeto está licenciado sob os termos da licença MIT. Consulte o arquivo [LICENSE](./LICENSE) para mais informações.

## Informações Adicionais
**Discente:** Vinícius Alves <br>
**Docente:** José Anchieta <br>
**Disciplina:** Programação Avançada

Sistema desenvolvido como requisito avaliativo parcial da disciplina de Programação Avançada.

