CREATE TABLE CONSUMO(
	ID INT PRIMARY KEY AUTO_INCREMENT,
    VALOR DECIMAL(10,2) NOT NULL,
    TIPO BIT NOT NULL,
    DT_CONSUMO DATETIME default NOW(),
	ID_VEICULO INT
    );
 
 
INSERT INTO CONSUMO
	(VALOR, TIPO, ID_VEICULO)
VALUES
    (150, 0, 1),
    (200, 1, 2),
    (300, 1, 2),
    (250, 0, 2),
    (180, 0, 3),
    (100, 0, 4),
    (150, 1, 4);
-- DQL: SELECT
SELECT NOME
FROM USUARIO
WHERE id=1;

-- select com duas colunas
select nome, email
from usuario;

select 
	model,
    placa,
    ano,
    cor,
    id_usuario
from veiculo;

-- select com 2 condições
SELECT
	model,
    placa,
    cor,
    id_usuario
from veiculo
where id_usuario = 1 and cor='Prata';

SELECT
	model,
    placa,
    cor,
    id_usuario
from veiculo
where ano between '2018' and '2020';

select
	nome,email
from usuario
where nome like '%a%';

select
	nome, email
from usuario
where nome is not null;

SELECT
	model,
    placa,
    cor,
    id_usuario
from veiculo
where ano > '2019';

SELECT
	model,
    placa,
    cor,
    id_usuario
from veiculo
order by model desc
limit 1;

SELECT VALOR, DT_CONSUMO, TIPO, ID_VEICULO
FROM CONSUMO;	

SELECT
	ID_VEICULO,
    TIPO,
    COUNT(ID_VEICULO) AS QUANTIDADE
FROM CONSUMO
group by ID_VEICULO
ORDER BY QUANTIDADE DESC
LIMIT 1;

SELECT
ID_VEICULO,
	SUM(VALOR)
FROM CONSUMO
WHERE ID_VEICULO = 2;


SELECT
	U.ID,
    U.NOME,
	V.MODEL,
    V.PLACA,
    V.COR,
    C.VALOR,
    C.TIPO,
    COUNT(NOME) AS QTD,
	SUM(C.VALOR) AS TOTAL_GASTO
FROM USUARIO U
JOIN VEICULO V
ON V.ID_USUARIO = U.ID
JOIN CONSUMO C
ON C.ID_VEICULO = V.ID
group by U.NOME
HAVING TOTAL_GASTO BETWEEN 200 AND 300
order by TOTAL_GASTO DESC
LIMIT 1;
