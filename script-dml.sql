-- Dados da Acai Select From Paradise
-- Cadastro de categorias, fornecedores, funcionarios, produtos,
-- clientes, pedidos e pagamentos.

USE AcaiSelectDB;

-- --------------------------------------------------
-- Cenario 1 - Categorias e fornecedores:
-- Cadastro das categorias do cardapio e dos fornecedores da loja.
-- --------------------------------------------------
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

-- --------------------------------------------------
-- Cenario 2 - Funcionarios:
-- Cadastro dos funcionarios que trabalham na loja.
-- --------------------------------------------------
INSERT INTO Funcionario (idFuncionario, nome, cargo, telefone, dataContratacao) VALUES
(1, 'Ana Paula', 'Gerente', '84992220001', '2026-02-20'),
(2, 'Pedro Henrique', 'Atendente', '84992220002', '2026-02-25'),
(3, 'Luiza Ferreira', 'Atendente', '84992220003', '2026-02-25'),
(4, 'Rafael Costa', 'Caixa', '84992220004', '2026-02-26'),
(5, 'Marcos Lima', 'Auxiliar', '84992220005', '2026-02-26');

-- --------------------------------------------------
-- Cenario 3 - Produtos e estoque:
-- Cadastro dos produtos vendidos. Alguns acompanhamentos nao possuem
-- tamanho nem sabor, por isso esses campos ficam como NULL.
-- --------------------------------------------------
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

-- --------------------------------------------------
-- Cenario 4 - Clientes:
-- Cada cliente tem uma pequena historia para explicar seu cadastro.
-- --------------------------------------------------

-- Historia do Cliente 1 (Carlos Eduardo Silva):
-- Carlos Eduardo mora em Canguaretama e saiu do trabalho com muito calor
-- no fim da tarde do dia 01/03/2026; as 17:30 foi ate sua acaiteria
-- favorita para se refrescar e realizou seu cadastro no balcao.
INSERT INTO Cliente (idCliente, nome, telefone, dataCadastro) VALUES
(1, 'Carlos Eduardo Silva', '84999990001', '2026-03-01');

-- Historia do Cliente 2 (Maria Fernanda Oliveira):
-- Maria Fernanda e moradora de Goianinha e passou pela loja no dia
-- 01/03/2026 por volta das 19:00 com amigas apos a faculdade; fez seu
-- cadastro para conhecer os sabores da casa e voltar na semana seguinte.
INSERT INTO Cliente (idCliente, nome, telefone, dataCadastro) VALUES
(2, 'Maria Fernanda Oliveira', '84999990002', '2026-03-01');

-- Historia do Cliente 3 (Joao Pedro Santos):
-- Joao Pedro e estudante de Tibau do Sul e cadastrou-se no dia 02/03/2026
-- as 16:00 durante um passeio pelo centro para receber novidades da loja,
-- mas ainda nao fez pedidos (mantido sem compras para testes de LEFT JOIN).
INSERT INTO Cliente (idCliente, nome, telefone, dataCadastro) VALUES
(3, 'Joao Pedro Santos', '84999990003', '2026-03-02');

-- Historia do Cliente 4 (Beatriz Souza):
-- Beatriz mora em Baia Formosa e, apos uma caminhada na tarde quente de
-- 03/03/2026 as 16:45, entrou na acaiteria buscando uma bebida gelada
-- e um acai grande para repor as energias, fazendo seu cadastro na hora.
INSERT INTO Cliente (idCliente, nome, telefone, dataCadastro) VALUES
(4, 'Beatriz Souza', '84999990004', '2026-03-03');

-- Historia do Cliente 5 (Gabriel Alves):
-- Gabriel e morador de Vila Flor e chegou a acaiteria no inicio da noite
-- de 04/03/2026 as 19:15 acompanhado do irmao; fez seu cadastro no balcao
-- interessado nos combos promocionais para dividir.
INSERT INTO Cliente (idCliente, nome, telefone, dataCadastro) VALUES
(5, 'Gabriel Alves', '84999990005', '2026-03-04');

-- --------------------------------------------------
-- Cenario 5 - Pedidos:
-- Pedidos feitos pelos clientes na primeira semana da loja.
-- --------------------------------------------------

-- Pedido 101 — Primeira compra de Carlos Eduardo Silva (01/03/2026 as 17:30):
-- Logo apos concluir o cadastro na tarde abafada de domingo, Carlos Eduardo
-- (ID 1) foi atendido por Pedro Henrique (ID 2) e pediu 2 unidades de
-- Acai Tradicional 300ml com 1 Granola para aliviar o calor.
INSERT INTO Pedido (idPedido, dataPedido, statusPedido, idCliente, idFuncionario) VALUES
(101, '2026-03-01', 'Concluido', 1, 2);

-- Pedido 102 — Retorno de Carlos Eduardo Silva (02/03/2026 as 18:10):
-- Carlos Eduardo (ID 1) gostou tanto do atendimento que voltou no fim da
-- tarde do dia seguinte e pediu novamente com Pedro Henrique (ID 2)
-- 1 Acai Tradicional 500ml acompanhado de 1 Leite em po.
INSERT INTO Pedido (idPedido, dataPedido, statusPedido, idCliente, idFuncionario) VALUES
(102, '2026-03-02', 'Concluido', 1, 2);

-- Pedido 103 — Pedido de Maria Fernanda Oliveira (05/03/2026 as 16:20):
-- Na quinta-feira a tarde, Maria Fernanda (ID 2) voltou a loja para
-- experimentar o Acai com Cupuacu 300ml com cobertura de Chocolate,
-- sendo atendida no balcao por Pedro Henrique (ID 2).
INSERT INTO Pedido (idPedido, dataPedido, statusPedido, idCliente, idFuncionario) VALUES
(103, '2026-03-05', 'Concluido', 2, 2);

-- Pedido 104 — Pedido de Beatriz Souza (06/03/2026 as 17:00):
-- No fim da tarde de sexta-feira, Beatriz Souza (ID 4) passou pela loja
-- e pediu com a atendente Luiza Ferreira (ID 3) 1 Acai Tradicional 500ml
-- junto com 1 Suco de Laranja 300ml bem gelado.
INSERT INTO Pedido (idPedido, dataPedido, statusPedido, idCliente, idFuncionario) VALUES
(104, '2026-03-06', 'Concluido', 4, 3);

-- Pedido 105 — Pedido de Gabriel Alves (07/03/2026 as 19:40):
-- No sabado a noite, Gabriel Alves (ID 5) voltou com o irmao e pediu
-- com a atendente Luiza Ferreira (ID 3) 1 Combo Paradise Duplo.
INSERT INTO Pedido (idPedido, dataPedido, statusPedido, idCliente, idFuncionario) VALUES
(105, '2026-03-07', 'Concluido', 5, 3);

-- --------------------------------------------------
-- Cenario 6 - Itens dos pedidos:
-- Aqui ficam os produtos, quantidades e precos de cada pedido.
-- --------------------------------------------------

-- Itens do Pedido 101 (Carlos Eduardo: 2x Acai Tradicional 300ml + 1x Granola):
INSERT INTO ItemPedido (idPedido, idProduto, quantidade, precoUnitario) VALUES
(101, 1, 2, 12.00),
(101, 4, 1, 3.00);

-- Itens do Pedido 102 (Carlos Eduardo: 1x Acai Tradicional 500ml + 1x Leite em po):
INSERT INTO ItemPedido (idPedido, idProduto, quantidade, precoUnitario) VALUES
(102, 2, 1, 18.00),
(102, 5, 1, 2.50);

-- Itens do Pedido 103 (Maria Fernanda: 1x Acai com Cupuacu 300ml + 1x Chocolate):
INSERT INTO ItemPedido (idPedido, idProduto, quantidade, precoUnitario) VALUES
(103, 3, 1, 14.00),
(103, 6, 1, 3.50);

-- Itens do Pedido 104 (Beatriz Souza: 1x Acai Tradicional 500ml + 1x Suco de Laranja):
INSERT INTO ItemPedido (idPedido, idProduto, quantidade, precoUnitario) VALUES
(104, 2, 1, 18.00),
(104, 7, 1, 6.00);

-- Itens do Pedido 105 (Gabriel Alves: 1x Combo Paradise Duplo):
INSERT INTO ItemPedido (idPedido, idProduto, quantidade, precoUnitario) VALUES
(105, 9, 1, 25.00);

-- --------------------------------------------------
-- Cenario 7 — Confirmacao dos Pagamentos no Caixa:
-- Ao finalizar cada atendimento, o caixa registra a forma de pagamento
-- utilizada pelo cliente (Pix, Cartao ou Dinheiro) e o valor quitado.
-- --------------------------------------------------

-- Pagamento do Pedido 101 (Carlos Eduardo pagou R$ 27,00 via Pix):
INSERT INTO Pagamento (idPagamento, idPedido, formaPagamento, dataPagamento, valorPago) VALUES
(1, 101, 'Pix', '2026-03-01', 27.00);

-- Pagamento do Pedido 102 (Carlos Eduardo pagou R$ 20,50 no Cartao):
INSERT INTO Pagamento (idPagamento, idPedido, formaPagamento, dataPagamento, valorPago) VALUES
(2, 102, 'Cartao', '2026-03-02', 20.50);

-- Pagamento do Pedido 103 (Maria Fernanda pagou R$ 17,50 em Dinheiro):
INSERT INTO Pagamento (idPagamento, idPedido, formaPagamento, dataPagamento, valorPago) VALUES
(3, 103, 'Dinheiro', '2026-03-05', 17.50);

-- Pagamento do Pedido 104 (Beatriz Souza pagou R$ 24,00 via Pix):
INSERT INTO Pagamento (idPagamento, idPedido, formaPagamento, dataPagamento, valorPago) VALUES
(4, 104, 'Pix', '2026-03-06', 24.00);

-- Pagamento do Pedido 105 (Gabriel Alves pagou R$ 25,00 no Cartao):
INSERT INTO Pagamento (idPagamento, idPedido, formaPagamento, dataPagamento, valorPago) VALUES
(5, 105, 'Cartao', '2026-03-07', 25.00);

-- --------------------------------------------------
-- Etapa 2 - Ajustes e exclusoes
-- --------------------------------------------------

-- Registros de teste que serao usados nas consultas antes de serem excluidos.
INSERT INTO Cliente (idCliente, nome, telefone, dataCadastro, ativo) VALUES
(6, 'Carlos Eduardo Silva (Teste)', '84999990006', '2026-03-04', TRUE);

INSERT INTO Produto (idProduto, nome, tipo, tamanho, sabor, preco, quantidadeEstoque, idCategoria, idFornecedor) VALUES
(10, 'Acai Teste Producao', 'Teste', '300ml', 'Teste', 10.00, 5, 1, 1);

INSERT INTO Pedido (idPedido, dataPedido, statusPedido, idCliente, idFuncionario, observacao) VALUES
(106, '2026-03-08', 'Cancelado', 6, 2, 'Pedido de teste cancelado');

INSERT INTO ItemPedido (idPedido, idProduto, quantidade, precoUnitario) VALUES
(106, 10, 1, 10.00);

INSERT INTO Pagamento (idPagamento, idPedido, formaPagamento, dataPagamento, valorPago) VALUES
(6, 106, 'Pix', '2026-03-08', 10.00);

-- ---------------------------------------------------------------------
-- Cenario 8 - Atualizacoes dos dados
-- Os IDs foram conferidos nas consultas do script-dql.sql.
-- ---------------------------------------------------------------------

-- 1) Cliente 1: padronizacao do telefone com DDI +55
UPDATE Cliente
SET telefone = '+5584999990001'
WHERE idCliente = 1;

-- 2) Cliente 3: marcado como inativo por ainda nao ter realizado compras
UPDATE Cliente
SET ativo = FALSE
WHERE idCliente = 3;

-- 3) Produto 6 (Chocolate): reposicao de estoque para 25 unidades
UPDATE Produto
SET quantidadeEstoque = 25
WHERE idProduto = 6;

-- 4) Produto 8 (Mousse de Maracuja): reajuste de preco para R$ 9,00
UPDATE Produto
SET preco = 9.00
WHERE idProduto = 8;

-- 5) Produto 9 (Combo Paradise Duplo): ajuste de estoque para 20 combos
UPDATE Produto
SET quantidadeEstoque = 20
WHERE idProduto = 9;

-- 6) Pedido 101: preenchimento da observacao operacional
UPDATE Pedido
SET observacao = 'Entregue no balcao - sem gelo extra'
WHERE idPedido = 101;

-- 7) Pedido 103: registro de preferencia do cliente no pedido
UPDATE Pedido
SET observacao = 'Cliente solicitou chocolate extra'
WHERE idPedido = 103;

-- 8) Pedido 104: registro de retirada na loja
UPDATE Pedido
SET observacao = 'Retirada na loja na sexta a tarde'
WHERE idPedido = 104;

-- ---------------------------------------------------------------------
-- Cenario 9 - Exclusao dos registros de teste
-- Primeiro sao apagados os dados ligados ao pedido e depois o pedido,
-- o cliente e o produto de teste.
-- ---------------------------------------------------------------------
DELETE FROM Pagamento WHERE idPedido = 106;
DELETE FROM ItemPedido WHERE idPedido = 106;
DELETE FROM Pedido WHERE idPedido = 106;
DELETE FROM Cliente WHERE idCliente = 6;
DELETE FROM Produto WHERE idProduto = 10;
