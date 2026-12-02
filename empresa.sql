
CREATE TABLE funcionarios (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(50) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    idade INT NOT NULL,
    data_admissao DATE NOT NULL
);

INSERT INTO funcionarios (nome, cargo, salario, idade, data_admissao) VALUES
('Ana', 'Analista', 3000.00, 29, '2020-01-15'),
('Bruno', 'Gerente', 6000.00, 40, '2015-07-22'),
('Carla', 'Assistente', 2000.00, 25, '2021-03-10'),
('Diego', 'Estagiário', 1000.00, 21, '2023-02-01'),
('Elisa', 'Analista', 3000.00, 32, '2019-11-09'),
('Fábio', 'Coordenador', 4000.00, 36, '2018-04-18');


-- 4. 
SELECT *, ROUND(salario * 0.15, 2) AS bonus_15
FROM funcionarios;

-- 5. 
SELECT nome, salario, (salario * 12) AS salario_anual
FROM funcionarios;

-- 6. 
SELECT nome, salario, ROUND(salario * 0.92, 2) AS salario_liquido
FROM funcionarios;

-- 7. 
SELECT nome, idade, (idade % 2) AS resto_divisao,
       CASE WHEN idade % 2 = 0 THEN 'Par' ELSE 'Ímpar' END AS tipo_idade
FROM funcionarios;

-- 8. 
SELECT * FROM funcionarios WHERE salario > 3000;

-- 9. 
SELECT * FROM funcionarios WHERE idade <= 30;

-- 10.
SELECT * FROM funcionarios WHERE cargo <> 'Estagiário';

-- 11. 
SELECT * FROM funcionarios WHERE data_admissao < '2020-01-01';

-- 12. 
SELECT * FROM funcionarios WHERE salario > 2000 AND idade < 30;

-- 13. 
SELECT * FROM funcionarios WHERE cargo = 'Analista' OR cargo = 'Gerente';

-- 14. 
SELECT * FROM funcionarios WHERE cargo NOT IN ('Assistente');

-- 15. 
SELECT * FROM funcionarios WHERE idade >= 25 AND idade <= 35 AND salario > 3000;

-- 16.
SELECT * FROM funcionarios WHERE idade BETWEEN 25 AND 35;

-- 17. 
SELECT * FROM funcionarios WHERE cargo IN ('Analista', 'Gerente', 'Coordenador');

-- 18. 
SELECT * FROM funcionarios WHERE nome LIKE 'A%';

-- 19.
SELECT * FROM funcionarios WHERE nome LIKE '%o';

-- 20. 
SELECT * FROM funcionarios WHERE data_admissao IS NULL;

-- 21. 
SELECT * FROM funcionarios WHERE data_admissao IS NOT NULL;

-- 22. 
SELECT NOW() AS data_hora_atual;

-- 23.
SELECT CURRENT_DATE AS data_atual, CURRENT_TIME AS hora_atual;

-- 24. 
SELECT nome, data_admissao, EXTRACT(YEAR FROM data_admissao) AS ano_admissao
FROM funcionarios;

-- 25.
SELECT nome, data_admissao, (data_admissao + INTERVAL '1 year')::DATE AS proxima_avaliacao
FROM funcionarios;

-- 26.
SELECT nome, data_admissao, (CURRENT_DATE - data_admissao) AS dias_na_empresa
FROM funcionarios;

-- 27. 
SELECT ABS(-150.45) AS valor_absoluto;

-- 28. 
SELECT nome, ROUND(salario * 0.15, 2) AS bonus_arredondado
FROM funcionarios;

-- 29. 
SELECT nome, (salario * 12) AS salario_anual,
       CEIL(salario * 12) AS arredondado_cima,
       FLOOR(salario * 12) AS arredondado_baixo
FROM funcionarios;

-- 30. 
SELECT nome, idade, ROUND(SQRT(idade)::numeric, 2) AS raiz_idade
FROM funcionarios;

-- 31. 
SELECT nome, idade, POWER(2, idade) AS potencia_idade
FROM funcionarios;

-- 32. 
SELECT UPPER(nome) AS nome_maiusculo FROM funcionarios;

-- 33.
SELECT LOWER(nome) AS nome_minusculo FROM funcionarios;

-- 34. 
SELECT CONCAT('Funcionário: ', nome) AS descricao FROM funcionarios;

-- 35.
SELECT nome, SUBSTRING(nome FROM 1 FOR 3) AS tres_primeiras_letras FROM funcionarios;

-- 36. 
SELECT nome, CHAR_LENGTH(nome) AS tamanho_nome FROM funcionarios;

-- 37. 
SELECT TRIM(nome) AS nome_limpo FROM funcionarios;

-- 38. 
SELECT COUNT(*) AS total_funcionarios FROM funcionarios;

-- 39. 
SELECT SUM(salario) AS soma_salarios FROM funcionarios;


-- 41. Mostre o maior e o menor salário ('MAX()' e 'MIN()').
SELECT MAX(salario) AS maior_salario, MIN(salario) AS menor_salario FROM funcionarios;



SELECT 
    TRIM(nome) AS nome_funcionario,
    cargo,
    salario AS salario_atual,
    ROUND(salario * 0.10, 2) AS bonus_10,
    ROUND(salario + (salario * 0.10), 2) AS salario_total,
    data_admissao,
    (CURRENT_DATE - data_admissao) AS dias_na_empresa,
    CONCAT('Funcionário: ', TRIM(nome), ' | Cargo: ', TRIM(cargo)) AS descricao
FROM funcionarios;