-- =====================================================================
-- PROJETO DE BANCO DE DADOS: ACAI SELECT FROM PARADISE
-- DML - Povoamento Orientado a Cenarios Reais do Negocio
-- Alunos: Diego Soares da Rocha e João Lucas do Nascimento Lima
-- =====================================================================

USE AcaiSelectDB;

-- =====================================================================
-- Cenario 1 — Configuracao Inicial de Categorias e Fornecedores:
-- Antes de abrir as portas da Acai Select From Paradise, a administracao
-- estruturou as categorias do cardapio (Acais, Acompanhamentos, Bebidas,
-- Sobremesas e Combos) e fechou parceria com 5 fornecedores regionais
-- para abastecer a loja com polpas, cereais, doces e bebidas.
-- =====================================================================
INSERT INTO Categoria (idCategoria, nome, descricao, ativa, dataCadastro) VALUES
(1, 'Acais', 'Acais tradicionais e especiais em diferentes tamanhos e sabores', TRUE, '2026-02-20'),
(2, 'Acompanhamentos', 'Complementos, frutas, cereais e caldas para adicionar ao acai', TRUE, '2026-02-20'),
(3, 'Bebidas', 'Sucos naturais, agua e refrigerantes para acompanhar os pedidos', TRUE, '2026-02-20'),
(4, 'Sobremesas', 'Opcoes doces e cremes gelados prontos da casa', TRUE, '2026-02-20'),
(5, 'Combos', 'Combinacoes promocionais de acai com acompanhamentos e bebidas', TRUE, '2026-02-20');

INSERT INTO Fornecedor (idFornecedor, nome, telefone, produtoFornecido, cidade) VALUES
(1, 'Frutas Nordeste', '84991110001', 'Polpa de acai e cupuacu', 'Santa Cruz'),
(2, 'Distribuidora Doce Sabor', '84991110002', 'Leite em po, chocolate e sobremesas', 'Natal'),
(3, 'Cereais Potiguar', '84991110003', 'Granola artesanal e castanhas', 'Currais Novos'),
(4, 'Bebidas Central', '84991110004', 'Sucos naturais e agua mineral', 'Natal'),
(5, 'Mix de Ingredientes', '84991110005', 'Caldas, coberturas e embalagens para combos', 'Santa Cruz');

-- =====================================================================
-- Cenario 2 — Contratacao e Cadastro da Equipe:
-- Na semana anterior a inauguracao, a loja contratou e cadastrou sua
-- equipe inicial liderada pela gerente Ana Paula e pelo atendente
-- Pedro Henrique, alem de outros colaboradores para atendimento e caixa.
-- =====================================================================
INSERT INTO Funcionario (idFuncionario, nome, cargo, telefone, dataContratacao) VALUES
(1, 'Ana Paula', 'Gerente', '84992220001', '2026-02-20'),
(2, 'Pedro Henrique', 'Atendente', '84992220002', '2026-02-25'),
(3, 'Luiza Ferreira', 'Atendente', '84992220003', '2026-02-25'),
(4, 'Rafael Costa', 'Caixa', '84992220004', '2026-02-26'),
(5, 'Marcos Lima', 'Auxiliar', '84992220005', '2026-02-26');

-- =====================================================================
-- Cenario 3 — Montagem do Catalogo e Estoque Inicial de Produtos:
-- Com categorias e fornecedores definidos, a gerente registrou os acais
-- e acompanhamentos oficiais da casa (Acai Tradicional 300ml e 500ml,
-- Acai com Cupuacu 300ml, Granola, Leite em po, Chocolate) e completou
-- o cardapio com bebidas, sobremesa e combo promocional.
-- Para os acompanhamentos, tamanho e sabor permanecem vazios (NULL).
-- =====================================================================
INSERT INTO Produto
(idProduto, nome, tipo, tamanho, sabor, preco, quantidadeEstoque, idCategoria, idFornecedor) VALUES
(1, 'Acai Tradicional', 'Acai', '300ml', 'Tradicional', 12.00, 40, 1, 1),
(2, 'Acai Tradicional', 'Acai', '500ml', 'Tradicional', 18.00, 30, 1, 1),
(3, 'Acai com Cupuacu', 'Acai', '300ml', 'Cupuacu', 14.00, 25, 1, 1),
(4, 'Granola', 'Acompanhamento', NULL, NULL, 3.00, 20, 2, 3),
(5, 'Leite em po', 'Acompanhamento', NULL, NULL, 2.50, 15, 2, 2),
(6, 'Chocolate', 'Acompanhamento', NULL, NULL, 3.50, 8, 2, 2),
(7, 'Suco de Laranja', 'Bebida', '300ml', 'Laranja', 6.00, 18, 3, 4),
(8, 'Mousse de Maracuja', 'Sobremesa', '200ml', 'Maracuja', 8.50, 12, 4, 2),
(9, 'Combo Paradise Duplo', 'Combo', '2x 300ml', 'Tradicional', 25.00, 15, 5, 5);

-- =====================================================================
-- Cenario 4 — Inauguracao e Cadastro dos Primeiros Clientes:
-- A partir do dia 01/03/2026, os primeiros clientes realizaram seu
-- cadastro na loja: Carlos Eduardo Silva, Maria Fernanda Oliveira,
-- Joao Pedro Santos e novos clientes que chegaram nos dias seguintes.
-- =====================================================================
INSERT INTO Cliente (idCliente, nome, telefone, dataCadastro) VALUES
(1, 'Carlos Eduardo Silva', '84999990001', '2026-03-01'),
(2, 'Maria Fernanda Oliveira', '84999990002', '2026-03-01'),
(3, 'Joao Pedro Santos', '84999990003', '2026-03-02'),
(4, 'Beatriz Souza', '84999990004', '2026-03-03'),
(5, 'Gabriel Alves', '84999990005', '2026-03-04');

-- =====================================================================
-- Cenario 5 — Registro dos Pedidos na Primeira Semana de Operacao:
-- Os atendimentos comecam a acontecer na loja:
-- Pedido 101 (01/03): Carlos Eduardo compra 2 acais 300ml + 1 granola (R$ 27,00).
-- Pedido 102 (02/03): Carlos Eduardo retorna e pede 1 acai 500ml + leite em po (R$ 20,50).
-- Pedido 103 (05/03): Maria Fernanda pede 1 acai com cupuacu + chocolate (R$ 17,50).
-- Pedido 104 (06/03): Beatriz Souza compra 1 acai 500ml + suco de laranja (R$ 24,00).
-- Pedido 105 (07/03): Gabriel Alves pede 1 Combo Paradise Duplo (R$ 25,00).
-- Obs.: Joao Pedro Santos (ID 3) segue cadastrado sem pedidos ainda.
-- =====================================================================
INSERT INTO Pedido
(idPedido, dataPedido, valorTotal, statusPedido, idCliente, idFuncionario) VALUES
(101, '2026-03-01', 27.00, 'Concluido', 1, 2),
(102, '2026-03-02', 20.50, 'Concluido', 1, 2),
(103, '2026-03-05', 17.50, 'Concluido', 2, 2),
(104, '2026-03-06', 24.00, 'Concluido', 4, 3),
(105, '2026-03-07', 25.00, 'Concluido', 5, 3);

-- =====================================================================
-- Cenario 6 — Detalhamento dos Itens de Cada Pedido (1a Forma Normal):
-- Cada produto escolhido nos pedidos acima e registrado na tabela
-- associativa ItemPedido com sua quantidade e preco unitario vigente.
-- =====================================================================
INSERT INTO ItemPedido (idPedido, idProduto, quantidade, precoUnitario) VALUES
(101, 1, 2, 12.00),
(101, 4, 1, 3.00),
(102, 2, 1, 18.00),
(102, 5, 1, 2.50),
(103, 3, 1, 14.00),
(103, 6, 1, 3.50),
(104, 2, 1, 18.00),
(104, 7, 1, 6.00),
(105, 9, 1, 25.00);

-- =====================================================================
-- Cenario 7 — Confirmacao dos Pagamentos no Caixa:
-- Ao finalizar cada atendimento, o caixa registra a forma de pagamento
-- utilizada pelo cliente (Pix, Cartao ou Dinheiro) e o valor quitado.
-- =====================================================================
INSERT INTO Pagamento (idPagamento, idPedido, formaPagamento, dataPagamento, valorPago) VALUES
(1, 101, 'Pix', '2026-03-01', 27.00),
(2, 102, 'Cartao', '2026-03-02', 20.50),
(3, 103, 'Dinheiro', '2026-03-05', 17.50),
(4, 104, 'Pix', '2026-03-06', 24.00),
(5, 105, 'Cartao', '2026-03-07', 25.00);

USE AcaiSelectDB;

-- 1. Conferir todas as tabelas individualmente
SELECT * FROM Cliente;
SELECT * FROM Funcionario;
SELECT * FROM Fornecedor;
SELECT * FROM Categoria;
SELECT * FROM Produto;
SELECT * FROM Pedido;
SELECT * FROM ItemPedido;
SELECT * FROM Pagamento;

-- 2. Conferir pedidos completos com cliente, atendente e forma de pagamento (INNER JOIN)
SELECT
    p.idPedido AS 'Pedido',
    p.dataPedido AS 'Data',
    c.nome AS 'Cliente',
    f.nome AS 'Atendente',
    p.valorTotal AS 'Valor Total',
    pg.formaPagamento AS 'Pagamento'
FROM Pedido p
INNER JOIN Cliente c ON p.idCliente = c.idCliente
INNER JOIN Funcionario f ON p.idFuncionario = f.idFuncionario
INNER JOIN Pagamento pg ON p.idPedido = pg.idPedido;

-- 3. Conferir todos os clientes, inclusive Joao Pedro que ainda nao fez pedido (LEFT JOIN)
SELECT
    c.idCliente AS 'ID Cliente',
    c.nome AS 'Cliente',
    p.idPedido AS 'Pedido',
    p.dataPedido AS 'Data'
FROM Cliente c
LEFT JOIN Pedido p ON c.idCliente = p.idCliente;

