USE GERENCIAMENTO_USUARIO;

-- COMANDO PARA DESCREVER A TABELA
DESC VEICULO;
SHOW TABLES;

ALTER TABLE VEICULO
ADD constraint FK_USUARIO
foreign key (ID_USUARIO)
REFERENCES USUARIO(ID)
ON DELETE CASCADE;


-- DML: MANIPULAÇÃO DOS DADOS
-- INSERT
	INSERT INTO USUARIO(NOME, EMAIL, SENHA) 
VALUES
	('Cristiano Oliveira dos Santos', 'cristiano.oliveira2069@gmail.com' , '1234');
-- INSERT: 2ª FORMA
INSERT INTO 
	USUARIO
VALUES
	('Andre Marques', 'andre@gmail.com' , '123@senha');

-- INSERT: 3ª FORMA
INSERT INTO 
	USUARIO(NOME, EMAIL, SENHA)
VALUES
	('Leonardo Novais', 'leonardo@gmail.com', '123'),
    ('Isabela Prazeres', 'isabela@gmail.com', '123'),
    ('Cris da Rocha', 'cris@gmail.com', '123'),
    ('Vincius Cavalcante', 'vinicius@gmail.com', '123'),
    ('Caio Mineiro', 'caio@gmail.com', '123');
    
INSERT INTO
	VEICULO(model, placa, ano, cor, ID_USUARIO)
VALUES
	('Yaris' , 'qpx-2030', '2015', 'Prata', 1),
    ('Punto' , 'osk-5621', '2020', 'Preto', 2),
    ('Celta' , 'ghv-4851', '2019', 'Vermelho', 3),
    ('Golf' , 'sok-9687', '2018', 'Branco', 4);

INSERT INTO
	VEICULO(model, placa, ano, cor, ID_USUARIO)
VALUES
	('Cronos' , 'qpt-2859', '2010', 'Prata', 1);
	
-- UPDATE
UPDATE USUARIO 
SET NOME = 'Gomes de Oliveira'
where id = 1;

-- DELETE
DELETE FROM VEICULO
WHERE ID = 1;

-- NÃO EXECUTAR
TRUNCATE TABLE VEICULO;