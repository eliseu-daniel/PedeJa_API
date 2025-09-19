# 🚀 MySQL com Docker Compose

Este projeto configura um banco de dados MySQL utilizando Docker Compose, com variáveis de ambiente organizadas no arquivo `/api/.env`.

---

## 📁 Estrutura de Pastas

/pedeja/
│
├── docker-compose.yml
│
├── webSite/
├── prisma/
│ │ └── schema.prisma
├── api/

---

## ⚙️ Variáveis de Ambiente (`api/.env`)

```env
DB_HOST=localhost
DB_USER=seuUser
DB_PASSWORD=suaSenha
DB_NAME=mydbcantinaetec

DATABASE_URL="mysql://${DB_USER}:${DB_PASSWORD}@${DB_HOST}:3306/${DB_NAME}"
```

📦 Como subir o ambiente

No terminal, execute:

```
docker-compose up -d
```

🧠 Prisma ORM
📦 Instalar dependências
```
cd api
npm install prisma --save-dev
npm install @prisma/client
```

🛠 Criar o schema

O arquivo api/prisma/schema.prisma contém o modelo das tabelas com base na estrutura SQL exportada do phpMyAdmin.

🔄 Rodar a migração
```
npx prisma migrate dev --name init
```

🔍 Comandos úteis do Prisma

Gerar client:
```
npx prisma generate
```

Visualizar banco de dados com Studio:
```
npx prisma studio
```

Resetar o banco (atenção: apaga dados):
```
npx prisma migrate reset
```

✅ Verificar se o container está rodando
```
docker ps
```

🛠 Acessar o MySQL via terminal
```
docker exec -it mysql_container mysql -u ${DB_USER} -p
```

🧹 Parar e remover containers
```
docker-compose down
```

ou para apagar tudo

```
docker-compose down -v --rmi all --remove-orphans
```

💾 Persistência de dados

Os dados do MySQL são armazenados em um volume Docker chamado mysql_data, garantindo que não sejam perdidos ao reiniciar os containers.

📌 Requisitos

Node.js

Docker

Docker Compose

Prisma CLI (npx prisma)

📡 Rotas da API e suas funcionalidades
Autenticação

    • POST /login
Recebe email e senha no corpo da requisição, realiza autenticação e retorna os dados do usuário (sem a senha).

Administradores (Adm)

    • GET /adm
Retorna todos os administradores cadastrados.

    • GET /adm/:id
Retorna um administrador específico pelo ID.

    • POST /adm
Cria um novo administrador.

    • PUT /adm/:id
Atualiza um administrador pelo ID.

    • DELETE /adm/:id
Remove um administrador pelo ID.

Clientes

    • GET /cliente
Retorna todos os clientes cadastrados.

    • GET /cliente/:id
Retorna um cliente específico pelo ID.

    • POST /cliente
Cria um novo cliente.

    • PUT /cliente/:id
Atualiza um cliente pelo ID.

    • DELETE /cliente/:id
Remove um cliente pelo ID.

Dados da Conta

    • GET /dadosConta/:id
Retorna os dados da conta de um cliente pelo ID (aparentemente retorna o cliente relacionado ao ID).

Pedidos

    • GET /pedido
Retorna todos os pedidos, com data formatada.

    • GET /pedido/:id
Retorna um pedido específico pelo ID, com data formatada.

    • POST /pedido
Cria um novo pedido, recebendo data, status e idCliente.

    • PUT /pedido/:id
Atualiza um pedido pelo ID.

    • DELETE /pedido/:id
Remove um pedido pelo ID.

Itens dos Pedidos

    • GET /item
Retorna todos os itens.

    • GET /item/:id
Retorna um item específico pelo ID.

    • POST /item
Cria um novo item associado a um pedido.

    • PUT /item/:id
Atualiza um item pelo ID.

    • DELETE /item/:id
Remove um item pelo ID.

Produtos (com upload de imagem)

    • POST /produto
Cria um novo produto, recebendo nome, descrição, preço, quantidade e uma imagem (upload via multer).