-- AULA DE LBD ÍNDICES NO SQL SERVER 28/08

-- 1. Criar tabela TB01:
Create table TB01
(c1 int not null, 
 c2 char(200) not null default '**')


-- 2. Inserir 100.000 linhas nesta tabela:
Begin
DECLARE @cnt INT = 0;

WHILE @cnt < 100000
BEGIN
   insert TB01(c1)
		select 1000; 
   SET @cnt = @cnt + 1;
END;
END;

-- Checando as inserções:
Select * from TB01;

Select COUNT(*) from TB01 -- OBS.: Tem 68.080 linhas, não coube 100.000


-- 3. Agora vamos inserir somente uma linha com o valor 2000:
Insert TB01(c1) values(2000);

-- Como pode ser visto, nós inserimos 10000 linhas na tabela com o valor de 1000 na coluna C1 e apenas uma linha  com o valor 2000.


-- 4. Vamos agora dar uma olhada no Plano de Excução para as duas consultas a seguir: 
-- Consulta 1
select c1, c2 from TB01 where c1=1000;
-- Consulta 2
select c1, c2 from TB01 where c1=2000;


-- 5. Vamos agora criar um Índice sobre a coluna C1:
--create a nonclustered index on column c1

create nonclustered index ix_TB01_C1 on TB01(c1);

-- Vamos executar novamente as consultas:
-- Consulta 1
select c1, c2 from TB01 where c1=1000;
-- Consulta 2
select c1, c2 from TB01 where c1=2000;


-- 6. Vamos verificar agora o plano de execução para a consulta abaixo:
-- Consulta 4
select c1, c2 from TB01 where c1=1500;
-- Consulta 5 – Qual será o plano aqui?  --> INDEX SEEK
select c1 from TB01 where c1=1000; 


