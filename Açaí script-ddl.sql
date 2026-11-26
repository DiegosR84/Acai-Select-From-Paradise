-- =====================================================================
-- PROJETO DE BANCO DE DADOS: ACAI SELECT FROM PARADISE
-- DDL - Definicao da Estrutura do Banco de Dados (8 Tabelas)
-- Adaptacao e evolucao do modelo trabalho.sql
-- Alunos: Diego Soares da Rocha e João Lucas do Nascimento Lima
-- =====================================================================

-- Apaga o banco caso ele ja exista para poder criar novamente
DROP DATABASE IF EXISTS AcaiSelectDB;

-- Criando o banco de dados da loja de acai
CREATE DATABASE AcaiSelectDB;
USE AcaiSelectDB;

-- =====================================================================
-- 1. TABELA CLIENTE
-- Guarda os dados dos clientes que fazem pedidos na loja.
-- =====================================================================
CREATE TABLE Cliente (
    idCliente INT UNSIGNED NOT NULL PRIMARY KEY,
    nome VARCHAR(125) NOT NULL,
    telefone VARCHAR(15) NOT NULL UNIQUE,
    dataCadastro DATE NOT NULL
);

-- =====================================================================
-- 2. TABELA FUNCIONARIO
-- Identifica os funcionarios da loja (gerente, atendente, caixa, etc.).
-- O funcionario pode ser associado aos pedidos que registra.
-- =====================================================================
CREATE TABLE Funcionario (
    idFuncionario INT UNSIGNED NOT NULL PRIMARY KEY,
    nome VARCHAR(125) NOT NULL,
    cargo VARCHAR(30) NOT NULL,
    telefone VARCHAR(15) UNIQUE,
    dataContratacao DATE NOT NULL
);

-- =====================================================================
-- 3. TABELA FORNECEDOR
-- Guarda os fornecedores responsaveis pelos insumos, polpas e bebidas.
-- =====================================================================
CREATE TABLE Fornecedor (
    idFornecedor INT UNSIGNED NOT NULL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(15) NOT NULL,
    produtoFornecido VARCHAR(100) NOT NULL,
    cidade VARCHAR(60) NOT NULL
);

-- =====================================================================
-- 4. TABELA CATEGORIA
-- Organiza o catalogo da loja (Acais, Acompanhamentos, Bebidas, etc.).
-- =====================================================================
CREATE TABLE Categoria (
    idCategoria INT UNSIGNED NOT NULL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL UNIQUE,
    descricao VARCHAR(150),
    ativa BOOLEAN NOT NULL DEFAULT TRUE,
    dataCadastro DATE NOT NULL
);

-- =====================================================================
-- 5. TABELA PRODUTO
-- Guarda os acais, acompanhamentos, bebidas e sobremesas disponiveis.
-- Tambem guarda o preco, a quantidade em estoque, categoria e fornecedor.
-- Para os acompanhamentos, tamanho e sabor podem ficar vazios (NULL).
-- =====================================================================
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

-- =====================================================================
-- 6. TABELA PEDIDO
-- Um cliente pode realizar varios pedidos (relacao 1:N).
-- Cada pedido guarda a data, o cliente, o atendente e o valor total.
-- idCliente e idFuncionario sao chaves estrangeiras (FK).
-- =====================================================================
CREATE TABLE Pedido (
    idPedido INT UNSIGNED NOT NULL PRIMARY KEY,
    dataPedido DATE NOT NULL,
    valorTotal DECIMAL(10,2) NOT NULL CHECK (valorTotal > 0),
    statusPedido VARCHAR(20) NOT NULL DEFAULT 'Concluido',
    idCliente INT UNSIGNED NOT NULL,
    idFuncionario INT UNSIGNED NOT NULL,

    CONSTRAINT fk_pedido_cliente
        FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente),

    CONSTRAINT fk_pedido_funcionario
        FOREIGN KEY (idFuncionario) REFERENCES Funcionario(idFuncionario)
);

-- =====================================================================
-- 7. TABELA ITEM_PEDIDO (1a FORMA NORMAL - 1FN)
-- Um pedido pode conter mais de um produto ou acompanhamento.
-- Por isso, em vez de criar produto1, produto2, produto3 no Pedido,
-- usamos esta tabela para registrar cada produto, quantidade e preco.
-- A chave primaria junta idPedido e idProduto.
-- =====================================================================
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

-- =====================================================================
-- 8. TABELA PAGAMENTO
-- Registra a forma e a data de pagamento vinculadas a cada pedido.
-- =====================================================================
CREATE TABLE Pagamento (
    idPagamento INT UNSIGNED NOT NULL PRIMARY KEY,
    idPedido INT UNSIGNED NOT NULL UNIQUE,
    formaPagamento VARCHAR(30) NOT NULL,
    dataPagamento DATE NOT NULL,
    valorPago DECIMAL(10,2) NOT NULL CHECK (valorPago > 0),

    CONSTRAINT fk_pagamento_pedido
        FOREIGN KEY (idPedido) REFERENCES Pedido(idPedido)
);
