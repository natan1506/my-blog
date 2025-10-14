## Descrição

Seguindo o meu aprendizado com Ruby, desenvolvi esse projeto: um blog simples desenvolvido com Ruby on Rails para praticar os conceitos básicos de CRUD, rotas, controllers, views e autenticação.

## Tecnologias utilizadas

- **Ruby**
- **Rails 8.0.3**
- **SQLite3** (desenvolvimento)
- **Puma** (servidor web)
- **Importmap**
- **Turbo (Hotwire)**
- **Stimulus**
- **Devise** (autenticação)
- **Jbuilder**
- **Solid Cache / Solid Queue / Solid Cable**
- **Bootsnap**
- **Kamal** (deploy)
- **Thruster**
- Desenvolvimento/Testes: **Rubocop Rails Omakase**, **Brakeman**, **Capybara**, **Selenium WebDriver**, **Web Console**

## Como executar localmente

Pré-requisitos:

- Ruby e Bundler instalados
- SQLite3 disponível no sistema

Passo a passo:

```bash
# 1) Instale as dependências
bundle install

# 2) Configure o banco de dados
bin/rails db:setup

# (opcional) Rode migrações se necessário
bin/rails db:migrate

# 3) Inicie o servidor
bin/rails server
```

Depois, acesse `http://localhost:3000` no navegador.
