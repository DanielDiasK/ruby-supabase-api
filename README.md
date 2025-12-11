
# Ruby Supabase API

Este projeto é uma API REST feita em Ruby usando Sinatra, que conecta ao Supabase e expõe dados de qualquer tabela do seu banco, através de endpoints definidos no código.

## Funcionalidades
- Consulta de dados de qualquer tabela do Supabase
- Endpoints públicos para clientes
- Fácil integração e expansão

## Requisitos
- Ruby 3.4 ou superior
- Bundler
- Conta e projeto no Supabase

## Instalação

1. **Clone o repositório:**
   ```sh
   git clone https://github.com/seu-usuario/seu-repo.git
   cd seu-repo
   ```

2. **Instale as dependências:**
   ```sh
   bundle install
   ```

3. **Crie o arquivo `.env`:**
   Crie um arquivo chamado `.env` na raiz do projeto com o seguinte conteúdo:
   ```env
   SUPABASE_URL=https://seu-projeto.supabase.co
   SUPABASE_KEY=sua-chave-api
   ```
   - Substitua pelos dados do seu projeto Supabase.

4. **Execute a API:**
   ```sh
   ruby app.rb
   ```

## Endpoints

Você pode criar endpoints para qualquer tabela do Supabase, basta definir no código Ruby. Exemplos:

- `GET /products` — Retorna todos os produtos cadastrados
- `GET /clientes/products` — Endpoint alternativo para clientes
- `GET /sua-tabela` — Basta criar o endpoint correspondente no código

## Observações
- Certifique-se de que as tabelas existem no Supabase.
- Para acesso público, crie uma política RLS de leitura conforme instruções do Supabase.
- Você pode expandir a API para incluir criação, edição e remoção de dados de qualquer tabela.
