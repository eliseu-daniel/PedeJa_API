-- CreateTable
CREATE TABLE `Cliente` (
    `idCliente` INTEGER NOT NULL AUTO_INCREMENT,
    `nomeCliente` VARCHAR(50) NOT NULL,
    `foneCliente` VARCHAR(11) NOT NULL,
    `emailCliente` VARCHAR(100) NOT NULL,
    `senhaCliente` VARCHAR(255) NOT NULL,

    PRIMARY KEY (`idCliente`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Administrador` (
    `idAdm` INTEGER NOT NULL AUTO_INCREMENT,
    `nomeAdm` VARCHAR(50) NOT NULL,
    `senhaAdm` VARCHAR(255) NOT NULL,
    `emailAdm` VARCHAR(100) NOT NULL,
    `foneAdm` VARCHAR(11) NULL,
    `idCliente` INTEGER NOT NULL,

    PRIMARY KEY (`idAdm`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Pedido` (
    `idPedido` INTEGER NOT NULL AUTO_INCREMENT,
    `dataHora` DATETIME(3) NOT NULL,
    `statusPedido` VARCHAR(12) NULL,
    `idCliente` INTEGER NOT NULL,

    PRIMARY KEY (`idPedido`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ItemPedido` (
    `idItem` INTEGER NOT NULL AUTO_INCREMENT,
    `idPedido` INTEGER NOT NULL,
    `descricao` VARCHAR(255) NULL,
    `quantidade` INTEGER NOT NULL,
    `precoUnitario` DECIMAL(10, 2) NOT NULL,
    `nomeItem` VARCHAR(50) NOT NULL,
    `imagemProduto` LONGBLOB NOT NULL,

    PRIMARY KEY (`idItem`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Produto` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nomeProduto` VARCHAR(255) NOT NULL,
    `descricaoProduto` VARCHAR(255) NOT NULL,
    `precoProduto` DECIMAL(10, 2) NOT NULL,
    `qtdProduto` INTEGER NOT NULL,
    `imagemProduto` LONGBLOB NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `Administrador` ADD CONSTRAINT `Administrador_idCliente_fkey` FOREIGN KEY (`idCliente`) REFERENCES `Cliente`(`idCliente`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Pedido` ADD CONSTRAINT `Pedido_idCliente_fkey` FOREIGN KEY (`idCliente`) REFERENCES `Cliente`(`idCliente`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ItemPedido` ADD CONSTRAINT `ItemPedido_idPedido_fkey` FOREIGN KEY (`idPedido`) REFERENCES `Pedido`(`idPedido`) ON DELETE RESTRICT ON UPDATE CASCADE;
