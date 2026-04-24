
DROP TABLE IF EXISTS compra;
DROP TABLE IF EXISTS produto;
DROP TABLE IF EXISTS cliente;
DROP TABLE IF EXISTS endereco;


CREATE TABLE endereco (
    codigo_endereco INTEGER PRIMARY KEY,
    cep TEXT NOT NULL,
    rua TEXT NOT NULL,
    numero INTEGER,
    cidade TEXT,
    bairro TEXT,
    estado TEXT
);


CREATE TABLE cliente (
    cpf TEXT PRIMARY KEY,
    nome TEXT NOT NULL,
    rg TEXT,
    fk_codigo_endereco INTEGER,
    data_nascimento DATE,
    FOREIGN KEY (fk_codigo_endereco) REFERENCES endereco(codigo_endereco)
);


CREATE TABLE produto (
    codigo INTEGER PRIMARY KEY,
    nome_produto TEXT NOT NULL,
    descricao TEXT,
    quantidade INTEGER,
    preco_unitario REAL
);

CREATE TABLE compra (
    fk_cpf_cliente TEXT,
    fk_codigo_produto INTEGER,
    data_hora_compra DATETIME,
    valor_total_compra REAL,
    PRIMARY KEY (fk_cpf_cliente, fk_codigo_produto),
    FOREIGN KEY (fk_cpf_cliente) REFERENCES cliente(cpf),
    FOREIGN KEY (fk_codigo_produto) REFERENCES produto(codigo)
);

INSERT INTO endereco VALUES
(1,'14547-000','Rua A',10,'SP','Centro','SP'),
(2,'21244-000','Rua B',20,'RJ','Copacabana','RJ'),
(3,'78454-000','Rua C',30,'BH','Savassi','MG'),
(4,'41221-000','Rua D',40,'Curitiba','Centro','PR'),
(5,'78455-000','Rua E',50,'Salvador','Barra','BA'),
(6,'64548-000','Rua F',60,'Fortaleza','Centro','CE'),
(7,'45415-000','Rua G',70,'Recife','Boa Viagem','PE'),
(8,'47945-000','Rua H',80,'Manaus','Centro','AM'),
(9,'14545-000','Rua I',90,'Porto Alegre','Centro','RS'),
(10,'48454-000','Rua J',100,'Brasília','Asa Sul','DF');

INSERT INTO cliente VALUES
('11111111111','Joao','123',1,'2000-01-01'),
('22222222222','Maria','456',2,'1999-02-02'),
('33333333333','Pedro','789',3,'1998-03-03'),
('44444444444','Ana','101',4,'2001-04-04'),
('55555555555','Lucas','102',5,'2002-05-05'),
('66666666666','Julia','103',6,'2003-06-06'),
('77777777777','Carlos','104',7,'1997-07-07'),
('88888888888','Fernanda','105',8,'1996-08-08'),
('99999999999','Bruno','106',9,'1995-09-09'),
('00000000000','Paula','107',10,'1994-10-10');

INSERT INTO produto VALUES
(1,'Notebook','Dell',10,3000),
(2,'Mouse','Logitech',50,100),
(3,'Teclado','Mecanico',30,200),
(4,'Monitor','LG',20,800),
(5,'Celular','Samsung',15,2500),
(6,'Tablet','Apple',10,4000),
(7,'Fone','JBL',25,300),
(8,'Camera','Canon',5,3500),
(9,'Impressora','HP',8,900),
(10,'HD','Seagate',20,500),
(11,'SSD','Kingston',30,600),
(12,'GPU','Nvidia',7,4500),
(13,'CPU','Intel',9,2000),
(14,'Fonte','Corsair',12,400),
(15,'Gabinete','NZXT',6,700),
(16,'Webcam','Logitech',15,250),
(17,'Microfone','Blue',10,600),
(18,'Cadeira','Gamer',5,1200),
(19,'Mesa','Escritorio',4,800),
(20,'Roteador','TP-Link',18,350);

INSERT INTO compra VALUES
('11111111111',1,'2026-01-01',3000),
('22222222222',2,'2026-02-01',100),
('33333333333',3,'2025-01-01',200),
('44444444444',4,'2026-03-01',800),
('55555555555',5,'2026-04-01',2500),
('66666666666',6,'2025-02-01',4000),
('77777777777',7,'2026-05-01',300),
('88888888888',8,'2026-06-01',3500),
('99999999999',9,'2025-03-01',900),
('00000000000',10,'2026-07-01',500),
('11111111111',11,'2026-08-01',600),
('22222222222',12,'2026-09-01',4500),
('33333333333',13,'2026-10-01',2000),
('44444444444',14,'2025-04-01',400),
('55555555555',15,'2026-11-01',700),
('66666666666',16,'2026-12-01',250),
('77777777777',17,'2025-05-01',600),
('88888888888',18,'2026-01-15',1200),
('99999999999',19,'2026-02-15',800),
('00000000000',20,'2026-03-15',350);

SELECT * FROM cliente;
SELECT * FROM endereco;
SELECT * FROM produto;
SELECT * FROM compra;