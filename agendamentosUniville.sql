 drop database if exists agendamentosUniville;
create database agendamentosUniville;
use agendamentosUniville;

create table usuario(
id int primary key auto_increment,
login varchar(255) unique not null,
senha varchar(255) not null,
nivel enum('Admin','Gerente'),
status enum('Ativo', 'Inativo')
);

create table professor(
id int primary key auto_increment,
nome varchar(255) not null,
matricula varchar(255) unique not null,
senha varchar(255) not null
);

create table curso(
id int primary key auto_increment,
nome varchar(255) not null
);

create table turma(
id int primary key auto_increment,
nome varchar(255) not null,
ano_ini int
);

create table disciplina(
id int primary key auto_increment,
nome varchar(255) not null
);

create table horario(
id int primary key auto_increment,
nome varchar(255),
periodo varchar(255),
horario_ini time,
horario_fim time
);

create table ambiente(
id int primary key auto_increment,
nome varchar(255) not null,
num_sala int,
andar int,
capacidade int,
observacao varchar(255)
);

create table prof_disc(
id_prof int,
id_disc int,

foreign key (id_prof) references professor(id),
foreign key (id_disc) references disciplina(id),

primary key(id_prof, id_disc)
);

create table dis_turma(
id_turma int,
id_disc int,

foreign key (id_turma) references turma(id),
foreign key (id_disc) references disciplina(id),

primary key(id_turma, id_disc)
);

create table turma_curso(
id_curso int,
id_turma int,

foreign key (id_curso) references curso(id),
foreign key (id_turma) references turma(id),

primary key(id_curso, id_turma)
);

create table reserva(
id int primary key auto_increment,
id_prof int,
id_turma int,
id_ambiente int,
id_horario int,
id_curso int,
id_disc int,

foreign key (id_prof) references professor(id),
foreign key (id_turma) references turma(id),
foreign key (id_ambiente) references ambiente(id),
foreign key (id_horario) references horario(id),
foreign key (id_curso) references curso(id),
foreign key (id_disc) references disciplina(id)
);