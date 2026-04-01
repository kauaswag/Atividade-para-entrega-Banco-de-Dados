
CREATE DATABASE "DB_CONDOMINIO"
    WITH
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'Portuguese_Brazil.1252'
    LC_CTYPE = 'Portuguese_Brazil.1252'
    LOCALE_PROVIDER = 'libc'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1
    IS_TEMPLATE = False;

create table edificio(
    id_ed serial, 
    endereco varchar(50),
    constraint pk_id_ed primary key (id_ed)
);

create table apto (
    id_ap serial,
    numero numeric,
    area varchar(50),
    id_ed int,
    constraint pk_id_ap primary key (id_ap),
    constraint fk_id_ed foreign key (id_ed) references edificio (id_ed)
);

insert into edificio (endereco) values 
('Avenida Paulista'),
('Avenida Paulista'),
('Avenida Paulista');

select * from edificio;

insert into apto (numero, area, id_ed) values 
(1, 'Area', 1), 
(2, 'Area', 3),
(2, 'Area', 4);

select * from apto;

DELETE FROM apto CASCADE;

DELETE FROM edificio WHERE id_ed = 1;
	
