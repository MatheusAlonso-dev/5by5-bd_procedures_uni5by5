create database Matheus_Alonso_04_Biblioteca;

use Matheus_Alonso_04_Biblioteca;

create table autor(
	codigo_autor int identity(1,1) not null,
	nome varchar(50) not null,
	nacionalidade varchar(20)

	constraint pk_autor primary key(codigo_autor)
);

create table livro(
	isbn int not null,
	titulo varchar(50) not null,
	editora varchar(50),
	ano_publicacao date,
	quantidade int not null,

	constraint pk_livro primary key(isbn)
);

create table autor_livro(
	codigo_autor int not null,
	isbn int not null,

	constraint pk_autor_livro primary key(codigo_autor,isbn),

	constraint fk_codigo_autor_livro foreign key(codigo_autor) references autor(codigo_autor),
	constraint fk_isbn_autor_livro foreign key(isbn) references livro(isbn)
);

create table Usuario(
	codigo_usuario int identity(1,1) not null,
	nome varchar(50) not null,
	email varchar(50) not null,
	telefone varchar(20),
	data_cadastro date not null,

	constraint pk_usuario primary key(codigo_usuario)
);

create table emprestimo(
	codigo_emprestimo int identity(1,1) not null,
	data_emprestimo date default getdate() not null,
	data_prevista date default dateadd(day,7,getdate()) not null,
	data_devolucao date,
	situacao varchar(9) default 'ativo' not null,
	isbn int not null,
	codigo_usuario int not null,

	constraint pk_emprestimo primary key(codigo_emprestimo),
	constraint fk_isbn_emprestimo foreign key(isbn) references livro(isbn),
	constraint fk_codigo_usuario_emprestimo foreign key(codigo_usuario) references usuario(codigo_usuario)
);

--ok