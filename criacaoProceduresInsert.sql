use Matheus_Alonso_04_Biblioteca;

--procedure para inserir autor
create or alter procedure sp_inserir_autor
	@nome varchar(50),
	@nacionalidade varchar(20) = null
as
begin
	insert into autor(nome,nacionalidade)

	values(@nome,@nacionalidade)	
end;

--procedure para inserir livro
create or alter procedure sp_inserir_livro
	@isbn int,
	@titulo varchar(50),
	@editora varchar(50) = null,
	@anoPublicacao date = null,
	@quantidade int
as
begin
	insert into livro(isbn,titulo,editora,ano_publicacao,quantidade)
	values(@isbn,@titulo,@editora,@anoPublicacao,@quantidade)	
end;

--procedure para vincular autor+livro
create or alter procedure sp_inserir_autor_livro
	@codigoAutor int,
	@isbn int
as
begin
	insert into autor_livro(codigo_autor,isbn)
	values(@codigoAutor,@isbn)
end;

--procedure para inserir usuario
create or alter procedure sp_inserir_usuario
	@nome varchar(50),
	@email varchar(50),
	@telefone varchar(20) = null
as
begin
	insert into usuario(nome,email,telefone,data_cadastro)
	values(@nome,@email,@telefone,CAST(GETDATE() AS DATE))
end;

--procedure para atualizar situacao emprestimo
create or alter procedure sp_atualizar_situacao_emprestimo
as
begin
	update emprestimo
	set situacao = 'atrasado'
	where situacao = 'ativo'
	and data_prevista < getdate();
end;

--procedure para fazer emprestimo
create or alter procedure sp_fazer_emprestimo
	@codigoUsuario int,
	@isbn int
as
begin
	declare @quantidade int

	select @quantidade = quantidade
	from livro
	where @isbn = isbn;

	--confere se esse livro existe e se tem quantidade disponivel para emprestimo
	if @quantidade is null or @quantidade <= 0
	begin
		return
	end;

	--confere se existe esse usuario
	if not exists(
		select 1
		from usuario
		where codigo_usuario = @codigoUsuario
		)
	begin
		return
	end;

	--confere se ja existe esse emprestimo ativo
	if exists(
		select 1
		from emprestimo
		where codigo_usuario = @codigoUsuario
		and isbn = @isbn
		and situacao <> 'devolvido'
	)
	begin
		return
	end;

	--executa procedure para atualizar situacao
	exec sp_atualizar_situacao_emprestimo;

	--confere se esse usuario possui atrasos
	if exists(
		select 1
		from emprestimo
		where codigo_usuario = @codigoUsuario and situacao = 'atrasado'
	)
	begin
		return
	end;

	--confere se esse usuario tem mais de 3 emprestimos ativos
	if(
		select count(*)
		from emprestimo
		where codigo_usuario = @codigoUsuario and situacao = 'ativo'
	)>2
	begin
		return
	end;

	--cadastrar emprestimo
	insert into emprestimo(isbn,codigo_usuario)
	values(@isbn,@codigoUsuario);

	update livro
	set quantidade = quantidade -1
	where isbn = @isbn;
end;

--procedure para fazer a devolucao
create or alter procedure sp_devolver_emprestimo
	@codigoUsuario int,
	@isbn int
as
begin
	--confere se esse usuario possui esse emprestimo
	if exists(
		select 1
		from emprestimo
		where codigo_usuario = @codigoUsuario and isbn = @isbn and situacao <> 'devolvido'
	)
	begin
		update livro
		set quantidade = quantidade +1
		where isbn = @isbn;

		update emprestimo
		set situacao = 'devolvido', data_devolucao = CAST(GETDATE() AS DATE)
		where codigo_usuario = @codigoUsuario and isbn = @isbn and situacao <> 'devolvido'
	end;
end;

--procedure para listar emprestimos com situacao atualizada
create or alter procedure sp_listar_emprestimos
as
begin
	exec sp_atualizar_situacao_emprestimo;

	select * from emprestimo;
end;