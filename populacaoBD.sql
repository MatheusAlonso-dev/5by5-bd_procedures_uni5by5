
USE Matheus_Alonso_04_Biblioteca;
GO

--script feito por IA apenas para popular as tabelas 

-- ==========================================
-- 1. CADASTRAR AUTORES
-- ==========================================

EXEC sp_inserir_autor
    @nome = 'Machado de Assis',
    @nacionalidade = 'Brasileira';

EXEC sp_inserir_autor
    @nome = 'George Orwell',
    @nacionalidade = 'Britânica';

EXEC sp_inserir_autor
    @nome = 'J. R. R. Tolkien',
    @nacionalidade = 'Britânica';

EXEC sp_inserir_autor
    @nome = 'Clarice Lispector';

-- ==========================================
-- 2. CADASTRAR LIVROS
-- ==========================================

EXEC sp_inserir_livro
    @isbn = 1001,
    @titulo = 'Dom Casmurro',
    @editora = 'Principis',
    @anoPublicacao = '1899-01-01',
    @quantidade = 3;

EXEC sp_inserir_livro
    @isbn = 1002,
    @titulo = '1984',
    @editora = 'Companhia das Letras',
    @anoPublicacao = '1949-01-01',
    @quantidade = 2;

EXEC sp_inserir_livro
    @isbn = 1003,
    @titulo = 'O Hobbit',
    @editora = 'HarperCollins',
    @anoPublicacao = '1937-01-01',
    @quantidade = 1;

EXEC sp_inserir_livro
    @isbn = 1004,
    @titulo = 'A Hora da Estrela',
    @quantidade = 2;

-- ==========================================
-- 3. VINCULAR AUTORES AOS LIVROS
-- ==========================================

-- Considerando que os autores foram cadastrados
-- na ordem apresentada, com códigos de 1 a 4.

EXEC sp_inserir_autor_livro 1, 1001;
EXEC sp_inserir_autor_livro 2, 1002;
EXEC sp_inserir_autor_livro 3, 1003;
EXEC sp_inserir_autor_livro 4, 1004;

-- ==========================================
-- 4. CADASTRAR USUÁRIOS
-- ==========================================

EXEC sp_inserir_usuario
    @nome = 'Carlos Oliveira',
    @email = 'carlos@email.com',
    @telefone = '16999990001';

EXEC sp_inserir_usuario
    @nome = 'Ana Souza',
    @email = 'ana@email.com',
    @telefone = '16999990002';

EXEC sp_inserir_usuario
    @nome = 'Pedro Santos',
    @email = 'pedro@email.com';

EXEC sp_inserir_usuario
    @nome = 'Mariana Lima',
    @email = 'mariana@email.com';

-- ==========================================
-- 5. REALIZAR EMPRÉSTIMOS
-- ==========================================

-- Carlos
EXEC sp_fazer_emprestimo 1, 1001;
EXEC sp_fazer_emprestimo 1, 1002;
EXEC sp_fazer_emprestimo 1, 1003;

-- Ana
EXEC sp_fazer_emprestimo 2, 1001;
EXEC sp_fazer_emprestimo 2, 1004;

-- Pedro
EXEC sp_fazer_emprestimo 3, 1002;

-- Mariana
EXEC sp_fazer_emprestimo 4, 1003;

-- ==========================================
-- 6. TESTAR REGRAS DE EMPRÉSTIMO
-- ==========================================

-- Tentar emprestar novamente o mesmo livro
-- para Carlos (deve ser bloqueado).
EXEC sp_fazer_emprestimo 1, 1001;

-- Tentar emprestar um quarto livro para Carlos
-- (deve ser bloqueado).
EXEC sp_fazer_emprestimo 1, 1004;

-- Tentar emprestar livro sem estoque
-- (deve ser bloqueado, se o estoque estiver zerado).
EXEC sp_fazer_emprestimo 4, 1003;

-- ==========================================
-- 7. TESTAR DEVOLUÇÕES
-- ==========================================

-- Carlos devolve Dom Casmurro.
EXEC sp_devolver_emprestimo 1, 1001;

-- Carlos tenta devolver novamente o mesmo livro.
-- Não deve incrementar o estoque novamente.
EXEC sp_devolver_emprestimo 1, 1001;

-- Carlos pode pegar Dom Casmurro novamente.
EXEC sp_fazer_emprestimo 1, 1001;

-- ==========================================
-- 8. CONSULTAR RESULTADOS
-- ==========================================

SELECT * FROM autor;
SELECT * FROM livro;
SELECT * FROM autor_livro;
SELECT * FROM usuario;
SELECT * FROM emprestimo;

exec sp_listar_emprestimos;