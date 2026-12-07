drop database solidariza;
create database solidariza
default character set utf8mb4
default collate utf8mb4_general_ci;
use solidariza;
create table usuarios(
id int auto_increment primary key,
nome varchar(100)not null,
email varchar (100) not null,
senha varchar (255) not null,
cep char (8)not null,
logradouro varchar(255),
bairro varchar(255),
cidade varchar (255),
uf char(2),
-- dados poupados pela API via cep--
nivel_acesso enum ('doador','admin') default 'doador' not null,
data_cadastro DATETIME not null default current_timestamp);


create table campanhas(
id int primary key auto_increment,
titulo varchar(150) not null,
descricao text not null,
status_campanha enum('ativa','inativa') default'ativa',
data_criacao DATETIME not null default current_timestamp);

create table doacoes (
  id int primary key auto_increment not null,
  usuario_id int not null,
  campanha_id int not null,
  item_descricao varchar(255) not null,
  quantidade int not null,
  status_logistica enum('pendente','aprovado','coletado') not null default 'pendente',
  data_registro datetime not null default current_timestamp,
  foreign key (usuario_id) references usuarios(id),
  foreign key (campanha_id) references campanhas(id)
) engine = InnoDB;

insert into campanhas (titulo, descricao) values
('Campanha do agasalho', 'Arrecadação de roupas de inverno, cobertores e calçados em bom estado para famílias em situação de vulnerabilidade.'),
('Cestas básicas solidária', 'Arrecadação de cestas básicas para famílias em situação de vulnerabilidade.'),
('Móveis que transformam', 'Doe móveis usados e eletrodomésticos em bom estado para famílias em situação de vulnerabilidade.');

use solidariza;
select * from campanhas;

select * from usuarios;