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