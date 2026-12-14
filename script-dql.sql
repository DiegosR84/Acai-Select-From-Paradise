-- Consultas da Acai Select From Paradise
-- Investigacoes e relatorios pedidos na atividade.

USE AcaiSelectDB;

-- --------------------------------------------------
-- INVESTIGACAO PARA OS AJUSTES (UPDATES)
-- Consultas para encontrar os 8 registros antes de alterar.
-- --------------------------------------------------

-- Investigacao 1 (Cliente 1 - telefone para padronizacao com DDI):
SELECT idCliente, nome, telefone, ativo
FROM Cliente
WHERE nome = 'Carlos Eduardo Silva' AND telefone = '84999990001';
-- Resultado encontrado:
-- | idCliente | nome                 | telefone    | ativo |
-- | 1         | Carlos Eduardo Silva | 84999990001 | 1     |

-- Investigacao 2 (Cliente 3 - cliente sem pedidos para status inativo):
SELECT idCliente, nome, telefone, ativo
FROM Cliente
WHERE nome = 'Joao Pedro Santos' AND telefone = '84999990003';
-- Resultado encontrado:
-- | idCliente | nome              | telefone    | ativo |
-- | 3         | Joao Pedro Santos | 84999990003 | 1     |

-- Investigacao 3 (Produto 6 - estoque baixo de Chocolate):
SELECT idProduto, nome, preco, quantidadeEstoque
FROM Produto
WHERE nome = 'Chocolate' AND tipo = 'Acompanhamento';
-- Resultado encontrado:
-- | idProduto | nome      | preco | quantidadeEstoque |
-- | 6         | Chocolate | 3.50  | 8                 |

-- Investigacao 4 (Produto 8 - preco da Mousse de Maracuja):
SELECT idProduto, nome, preco, quantidadeEstoque
FROM Produto
WHERE nome = 'Mousse de Maracuja' AND tipo = 'Sobremesa';
-- Resultado encontrado:
-- | idProduto | nome               | preco | quantidadeEstoque |
-- | 8         | Mousse de Maracuja | 8.50  | 12                |

-- Investigacao 5 (Produto 9 - estoque do Combo Paradise Duplo):
SELECT idProduto, nome, preco, quantidadeEstoque
FROM Produto
WHERE nome = 'Combo Paradise Duplo' AND tipo = 'Combo';
-- Resultado encontrado:
-- | idProduto | nome                 | preco | quantidadeEstoque |
-- | 9         | Combo Paradise Duplo | 25.00 | 15                |

-- Investigacao 6 (Pedido 101 - preenchimento de observacao operacional):
SELECT idPedido, statusPedido, observacao
FROM Pedido
WHERE dataPedido = '2026-03-01' AND statusPedido = 'Concluido'
  AND idCliente = (SELECT idCliente FROM Cliente WHERE nome = 'Carlos Eduardo Silva');
-- Resultado encontrado:
-- | idPedido | statusPedido | observacao         |
-- | 101      | Concluido    | Atendimento padrao |

-- Investigacao 7 (Pedido 103 - preenchimento de observacao operacional):
SELECT idPedido, statusPedido, observacao
FROM Pedido
WHERE dataPedido = '2026-03-05' AND statusPedido = 'Concluido'
  AND idCliente = (SELECT idCliente FROM Cliente WHERE nome = 'Maria Fernanda Oliveira');
-- Resultado encontrado:
-- | idPedido | statusPedido | observacao         |
-- | 103      | Concluido    | Atendimento padrao |

-- Investigacao 8 (Pedido 104 - preenchimento de observacao operacional):
SELECT idPedido, statusPedido, observacao
FROM Pedido
WHERE dataPedido = '2026-03-06' AND statusPedido = 'Concluido'
  AND idCliente = (SELECT idCliente FROM Cliente WHERE nome = 'Beatriz Souza');
-- Resultado encontrado:
-- | idPedido | statusPedido | observacao         |
-- | 104      | Concluido    | Atendimento padrao |

-- --------------------------------------------------
-- INVESTIGACAO PARA EXCLUSAO (DELETES)
-- A ordem abaixo evita problemas com as chaves estrangeiras:
-- 1) Pagamento (idPedido = 106) -> tabela filha de Pedido
-- 2) ItemPedido (idPedido = 106) -> tabela filha de Pedido e Produto
-- 3) Pedido (idPedido = 106) -> tabela pai
-- 4) Cliente (idCliente = 6) -> cadastro duplicado/teste
-- 5) Produto (idProduto = 10) -> produto de teste esquecido em producao
-- --------------------------------------------------

-- Registro invalido 1 (Cliente de teste/duplicado):
SELECT idCliente, nome, telefone, dataCadastro
FROM Cliente
WHERE nome LIKE '%Teste%';
-- Resultado encontrado:
-- | idCliente | nome                         | telefone    | dataCadastro |
-- | 6         | Carlos Eduardo Silva (Teste) | 84999990006 | 2026-03-04   |

-- Registro invalido 2 (Produto de teste esquecido em producao):
SELECT idProduto, nome, tipo, preco, quantidadeEstoque
FROM Produto
WHERE nome LIKE '%Teste%';
-- Resultado encontrado:
-- | idProduto | nome                | tipo  | preco | quantidadeEstoque |
-- | 10        | Acai Teste Producao | Teste | 10.00 | 5                 |

-- Registro invalido 3 (Pedido cancelado/teste e suas dependencias em tabelas filhas):
SELECT idPedido, dataPedido, statusPedido, idCliente, observacao
FROM Pedido
WHERE dataPedido = '2026-03-08' AND statusPedido = 'Cancelado'
  AND idCliente = (SELECT idCliente FROM Cliente WHERE nome = 'Carlos Eduardo Silva (Teste)');
-- Resultado encontrado (Pedido):
-- | idPedido | dataPedido | statusPedido | idCliente | observacao                |
-- | 106      | 2026-03-08 | Cancelado    | 6         | Pedido de teste cancelado |

SELECT idPedido, idProduto, quantidade, precoUnitario
FROM ItemPedido
WHERE idPedido = (
    SELECT p.idPedido
    FROM Pedido p
    INNER JOIN Cliente c ON p.idCliente = c.idCliente
    WHERE p.dataPedido = '2026-03-08'
      AND p.statusPedido = 'Cancelado'
      AND c.nome = 'Carlos Eduardo Silva (Teste)'
);
-- Resultado encontrado (Dependencia em ItemPedido):
-- | idPedido | idProduto | quantidade | precoUnitario |
-- | 106      | 10        | 1          | 10.00         |

SELECT idPagamento, idPedido, formaPagamento, valorPago
FROM Pagamento
WHERE idPedido = (
    SELECT p.idPedido
    FROM Pedido p
    INNER JOIN Cliente c ON p.idCliente = c.idCliente
    WHERE p.dataPedido = '2026-03-08'
      AND p.statusPedido = 'Cancelado'
      AND c.nome = 'Carlos Eduardo Silva (Teste)'
);
-- Resultado encontrado (Dependencia em Pagamento):
-- | idPagamento | idPedido | formaPagamento | valorPago |
-- | 6           | 106      | Pix            | 10.00     |

-- --------------------------------------------------
-- Etapa 3 - Relatorios
-- --------------------------------------------------

-- 3.1 - Mostrar os produtos de cada pedido, o cliente, a data e o valor.
SELECT
    c.nome AS cliente,
    p.idPedido AS pedido,
    p.dataPedido AS data_pedido,
    pr.nome AS produto,
    ip.quantidade AS quantidade,
    (ip.quantidade * ip.precoUnitario) AS subtotal
FROM Pedido p
INNER JOIN Cliente c ON p.idCliente = c.idCliente
INNER JOIN ItemPedido ip ON p.idPedido = ip.idPedido
INNER JOIN Produto pr ON ip.idProduto = pr.idProduto
ORDER BY p.dataPedido DESC, subtotal DESC;
-- Resultado encontrado:
-- | cliente                 | pedido | data_pedido | produto              | quantidade | subtotal |
-- | Gabriel Alves           | 105    | 2026-03-07  | Combo Paradise Duplo | 1          | 25.00    |
-- | Beatriz Souza           | 104    | 2026-03-06  | Acai Tradicional     | 1          | 18.00    |
-- | Beatriz Souza           | 104    | 2026-03-06  | Suco de Laranja      | 1          | 6.00     |
-- | Maria Fernanda Oliveira | 103    | 2026-03-05  | Acai com Cupuacu     | 1          | 14.00    |
-- | Maria Fernanda Oliveira | 103    | 2026-03-05  | Chocolate            | 1          | 3.50     |
-- | Carlos Eduardo Silva    | 102    | 2026-03-02  | Acai Tradicional     | 1          | 18.00    |
-- | Carlos Eduardo Silva    | 102    | 2026-03-02  | Leite em po          | 1          | 2.50     |
-- | Carlos Eduardo Silva    | 101    | 2026-03-01  | Acai Tradicional     | 2          | 24.00    |
-- | Carlos Eduardo Silva    | 101    | 2026-03-01  | Granola              | 1          | 3.00     |

-- 3.2 - Mostrar os clientes que ainda nao fizeram nenhum pedido.
SELECT
    c.idCliente,
    c.nome AS cliente,
    c.dataCadastro,
    p.idPedido,
    pg.idPagamento
FROM Cliente c
LEFT JOIN Pedido p ON c.idCliente = p.idCliente
LEFT JOIN Pagamento pg ON p.idPedido = pg.idPedido
WHERE p.idPedido IS NULL
ORDER BY c.nome ASC;
-- Resultado encontrado:
-- | idCliente | cliente           | dataCadastro | idPedido | idPagamento |
-- | 3         | Joao Pedro Santos | 2026-03-02   | NULL     | NULL        |

-- 3.3 - Mostrar a quantidade de pedidos e o total vendido por categoria.
SELECT
    cat.nome AS categoria,
    COUNT(DISTINCT p.idPedido) AS total_pedidos,
    SUM(ip.quantidade * ip.precoUnitario) AS faturamento_itens
FROM Categoria cat
INNER JOIN Produto pr ON cat.idCategoria = pr.idCategoria
INNER JOIN ItemPedido ip ON pr.idProduto = ip.idProduto
INNER JOIN Pedido p ON ip.idPedido = p.idPedido
GROUP BY cat.idCategoria, cat.nome
ORDER BY faturamento_itens DESC;
-- Resultado encontrado:
-- | categoria        | total_pedidos | faturamento_itens |
-- | Acais            | 4             | 74.00             |
-- | Combos           | 1             | 25.00             |
-- | Acompanhamentos  | 3             | 9.00              |
-- | Bebidas          | 1             | 6.00              |
