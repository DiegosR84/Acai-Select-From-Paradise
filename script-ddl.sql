-- Banco de dados da Acai Select From Paradise
-- Criacao das tabelas e alteracoes feitas no projeto

-- Apaga o banco antigo para criar novamente.
-- Execute esta parte somente quando for comecar do zero.
DROP DATABASE IF EXISTS AcaiSelectDB;

-- Criando o banco de dados da loja de acai
CREATE DATABASE AcaiSelectDB;
USE AcaiSelectDB;

-- --------------------------------------------------
-- 1. TABELA CLIENTE
-- Dados dos clientes da loja.
-- --------------------------------------------------
CREATE TABLE Cliente (
    idCliente INT UNSIGNED NOT NULL PRIMARY KEY,
    nome VARCHAR(125) NOT NULL,
    telefone VARCHAR(15) NOT NULL UNIQUE,
    dataCadastro DATE NOT NULL
);

-- --------------------------------------------------
-- 2. TABELA FUNCIONARIO
-- Funcionarios que atendem e registram os pedidos.
-- --------------------------------------------------
CREATE TABLE Funcionario (
    idFuncionario INT UNSIGNED NOT NULL PRIMARY KEY,
    nome VARCHAR(125) NOT NULL,
    cargo VARCHAR(30) NOT NULL,
    telefone VARCHAR(15) UNIQUE,
    dataContratacao DATE NOT NULL
);

-- --------------------------------------------------
-- 3. TABELA FORNECEDOR
-- Fornecedores dos produtos da loja.
-- --------------------------------------------------
CREATE TABLE Fornecedor (
    idFornecedor INT UNSIGNED NOT NULL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(15) NOT NULL,
    produtoFornecido VARCHAR(100) NOT NULL,
    cidade VARCHAR(60) NOT NULL
);

-- --------------------------------------------------
-- 4. TABELA CATEGORIA
-- Categorias dos produtos.
-- --------------------------------------------------
CREATE TABLE Categoria (
    idCategoria INT UNSIGNED NOT NULL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL UNIQUE,
    descricao VARCHAR(150),
    ativa BOOLEAN NOT NULL DEFAULT TRUE,
    dataCadastro DATE NOT NULL
);

-- --------------------------------------------------
-- 5. TABELA PRODUTO
-- Produtos vendidos, com preco, estoque, categoria e fornecedor.
-- Tamanho e sabor podem ficar vazios em alguns acompanhamentos.
-- --------------------------------------------------
CREATE TABLE Produto (
    idProduto INT UNSIGNED NOT NULL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    tipo VARCHAR(30) NOT NULL,
    tamanho VARCHAR(20),
    sabor VARCHAR(50),
    preco DECIMAL(10,2) NOT NULL CHECK (preco > 0),
    quantidadeEstoque INT NOT NULL DEFAULT 0 CHECK (quantidadeEstoque >= 0),
    idCategoria INT UNSIGNED NOT NULL,
    idFornecedor INT UNSIGNED NOT NULL,

    CONSTRAINT fk_produto_categoria
        FOREIGN KEY (idCategoria) REFERENCES Categoria(idCategoria),

    CONSTRAINT fk_produto_fornecedor
        FOREIGN KEY (idFornecedor) REFERENCES Fornecedor(idFornecedor)
);

-- --------------------------------------------------
-- 6. TABELA PEDIDO
-- Pedidos feitos pelos clientes e registrados pelos funcionarios.
-- --------------------------------------------------
CREATE TABLE Pedido (
    idPedido INT UNSIGNED NOT NULL PRIMARY KEY,
    dataPedido DATE NOT NULL,
    statusPedido VARCHAR(20) NOT NULL DEFAULT 'Concluido',
    idCliente INT UNSIGNED NOT NULL,
    idFuncionario INT UNSIGNED NOT NULL,

    CONSTRAINT fk_pedido_cliente
        FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente),

    CONSTRAINT fk_pedido_funcionario
        FOREIGN KEY (idFuncionario) REFERENCES Funcionario(idFuncionario)
);

-- --------------------------------------------------
-- 7. TABELA ITEM_PEDIDO (1a FORMA NORMAL - 1FN)
-- Produtos que fazem parte de cada pedido.
-- --------------------------------------------------
CREATE TABLE ItemPedido (
    idPedido INT UNSIGNED NOT NULL,
    idProduto INT UNSIGNED NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    precoUnitario DECIMAL(10,2) NOT NULL CHECK (precoUnitario > 0),

    PRIMARY KEY (idPedido, idProduto),

    CONSTRAINT fk_item_pedido
        FOREIGN KEY (idPedido) REFERENCES Pedido(idPedido),

    CONSTRAINT fk_item_produto
        FOREIGN KEY (idProduto) REFERENCES Produto(idProduto)
);

-- --------------------------------------------------
-- 8. TABELA PAGAMENTO
-- Pagamento de cada pedido.
-- --------------------------------------------------
CREATE TABLE Pagamento (
    idPagamento INT UNSIGNED NOT NULL PRIMARY KEY,
    idPedido INT UNSIGNED NOT NULL UNIQUE,
    formaPagamento VARCHAR(30) NOT NULL,
    dataPagamento DATE NOT NULL,
    valorPago DECIMAL(10,2) NOT NULL CHECK (valorPago > 0),

    CONSTRAINT fk_pagamento_pedido
        FOREIGN KEY (idPedido) REFERENCES Pedido(idPedido)
);

-- --------------------------------------------------
-- Etapa 1 - Alteracoes nas tabelas
-- --------------------------------------------------

-- Na tabela Cliente, foi criado o campo ativo para saber se o cliente
-- continua usando a loja. O telefone tambem ganhou mais espaco para o DDI.
ALTER TABLE Cliente
    ADD COLUMN ativo BOOLEAN NOT NULL DEFAULT TRUE,
    MODIFY COLUMN telefone VARCHAR(20) NOT NULL UNIQUE;

-- Na tabela Pedido, foi criado o campo observacao para guardar
-- pedidos especiais ou informacoes importantes do atendimento.
ALTER TABLE Pedido
    ADD COLUMN observacao VARCHAR(150) NOT NULL DEFAULT 'Atendimento padrao';
