-- 1. Listar todos os livros e seus respectivos autores
SELECT L.titulo, A.nome AS autor, L.preco
FROM livros L
JOIN autores A ON L.id_autor = A.id_autor;

-- 2. Verificar o total gasto por cada cliente
SELECT C.nome, SUM(V.total) AS total_gasto
FROM clientes C
JOIN vendas V ON C.id_cliente = V.id_cliente
GROUP BY C.nome;

-- 3. Listar os livros vendidos em uma venda específica
SELECT L.titulo, I.quantidade, I.subtotal
FROM itens_venda I
JOIN livros L ON I.id_livro = L.id_livro
WHERE I.id_venda = 1;