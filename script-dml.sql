-- Projeto de Banco de Dados: Acai Select From Paradise
-- DML - dados de exemplo em cenarios de funcionamento
-- Trabalho de aluno - IFRN, Informatica, 2º ano

USE AcaiSelectDB;

-- Cenario 1: Antes da inauguracao, a loja organiza categorias e fornecedores.
INSERT INTO Categoria (idCategoria, nome, descricao, ativa, dataCadastro) VALUES
(1, 'Acais', 'Acai em diferentes tamanhos e sabores', TRUE, '2026-03-01'),
(2, 'Acompanhamentos', 'Itens para adicionar ao acai', TRUE, '2026-03-01'),
(3, 'Bebidas', 'Bebidas para acompanhar os pedidos', TRUE, '2026-03-01'),
(4, 'Sobremesas', 'Opcoes doces da loja', TRUE, '2026-03-01'),
(5, 'Combos', 'Combos de produtos', TRUE, '2026-03-01');

INSERT INTO Fornecedor (idFornecedor, nome, telefone, produtoFornecido, cidade) VALUES
(1, 'Frutas Nordeste', '84991110001', 'Polpa de acai', 'Santa Cruz'),
(2, 'Distribuidora Doce Sabor', '84991110002', 'Leite em po e chocolate', 'Natal'),
(3, 'Cereais Potiguar', '84991110003', 'Granola', 'Currais Novos'),
(4, 'Bebidas Central', '84991110004', 'Sucos e agua', 'Natal'),
(5, 'Mix de Ingredientes', '84991110005', 'Complementos e caldas', 'Santa Cruz');

-- Cenario 2: A equipe e cadastrada para atender na loja.
INSERT INTO Funcionario (idFuncionario, nome, cargo, telefone, dataContratacao) VALUES
(1, 'Ana Paula', 'Gerente', '84992220001', '2026-02-20'),
(2, 'Pedro Henrique', 'Atendente', '84992220002', '2026-02-25'),
(3, 'Luiza Ferreira', 'Atendente', '84992220003', '2026-02-25'),
(4, 'Rafael Costa', 'Caixa', '84992220004', '2026-02-26'),
(5, 'Marcos Lima', 'Auxiliar', '84992220005', '2026-02-26');

-- Cenario 3: No dia da inauguracao, clientes se cadastram para comprar.
INSERT INTO Cliente (idCliente, nome, telefone, dataCadastro) VALUES
(1, 'Carlos Eduardo Silva', '84999990001', '2026-03-01'),
(2, 'Maria Fernanda Oliveira', '84999990002', '2026-03-01'),
(3, 'Joao Pedro Santos', '84999990003', '2026-03-02'),
(4, 'Beatriz Souza', '84999990004', '2026-03-03'),
(5, 'Gabriel Alves', '84999990005', '2026-03-04');

-- Cenario 4: A loja registra seus produtos, com precos, estoque e origem.
INSERT INTO Produto (idProduto, nome, tipo, tamanho, sabor, preco, quantidadeEstoque, idCategoria, idFornecedor) VALUES
(1, 'Acai Tradicional', 'Acai', '300ml', 'Tradicional', 12.00, 40, 1, 1),
(2, 'Acai Tradicional', 'Acai', '500ml', 'Tradicional', 18.00, 30, 1, 1),
(3, 'Acai com Cupuacu', 'Acai', '300ml', 'Cupuacu', 14.00, 25, 1, 1),
(4, 'Granola', 'Acompanhamento', NULL, NULL, 3.00, 20, 2, 3),
(5, 'Leite em po', 'Acompanhamento', NULL, NULL, 2.50, 15, 2, 2),
(6, 'Chocolate', 'Acompanhamento', NULL, NULL, 3.50, 12, 2, 2),
(7, 'Suco de laranja', 'Bebida', '300ml', 'Laranja', 6.00, 18, 3, 4),
(8, 'Calda de morango', 'Acompanhamento', NULL, 'Morango', 2.00, 10, 2, 5);

-- Cenario 5: Os primeiros pedidos sao registrados pelos atendentes.
-- Valores e itens abaixo correspondem a exemplos de compras.
INSERT INTO Pedido (idPedido, dataPedido, valorTotal, statusPedido, idCliente, idFuncionario) VALUES
(101, '2026-03-01', 27.00, 'Concluido', 1, 2),
(102, '2026-03-02', 20.50, 'Concluido', 2, 2),
(103, '2026-03-03', 17.50, 'Concluido', 3, 3),
(104, '2026-03-04', 18.00, 'Concluido', 4, 4),
(105, '2026-03-05', 20.00, 'Concluido', 5, 3);

-- Cenario 6: Cada pedido recebe seus itens e quantidades.
INSERT INTO ItemPedido (idPedido, idProduto, quantidade, precoUnitario) VALUES
(101, 1, 2, 12.00),
(101, 4, 1, 3.00),
(102, 2, 1, 18.00),
(102, 5, 1, 2.50),
(103, 3, 1, 14.00),
(103, 6, 1, 3.50),
(104, 2, 1, 18.00),
(105, 1, 1, 12.00),
(105, 7, 1, 6.00),
(105, 8, 1, 2.00);

-- Cenario 7: O caixa registra como os clientes pagaram.
INSERT INTO Pagamento (idPagamento, idPedido, formaPagamento, dataPagamento, valorPago) VALUES
(1, 101, 'Pix', '2026-03-01', 27.00),
(2, 102, 'Cartao', '2026-03-02', 20.50),
(3, 103, 'Dinheiro', '2026-03-03', 17.50),
(4, 104, 'Pix', '2026-03-04', 18.00),
(5, 105, 'Cartao', '2026-03-05', 20.00);

-- Cenario 8: A loja consulta alguns dados para acompanhar o funcionamento.
-- Exemplo: listar pedidos e seus clientes.
SELECT p.idPedido, p.dataPedido, c.nome, p.valorTotal
FROM Pedido p
INNER JOIN Cliente c ON p.idCliente = c.idCliente;

-- Exemplo: listar os produtos que precisam de reposicao (estoque baixo).
SELECT nome, quantidadeEstoque
FROM Produto
WHERE quantidadeEstoque <= 10;
