| Recurso / Objetivo | Como é no MySQL | Como é no PostgreSQL | Observação |
| :--- | :--- | :--- | :--- |
| **Autoincremento** (Item 1) | `INT AUTO_INCREMENT` | `SERIAL` ou `GENERATED ALWAYS AS IDENTITY` | O Postgres não possui a palavra-chave `AUTO_INCREMENT`. |
| **Extrair o Ano** (Item 24) | `YEAR(data_admissao)` | `EXTRACT(YEAR FROM data_admissao)` | O Postgres segue o padrão ANSI SQL `EXTRACT()` (ou `DATE_PART()`). |
| **Somar Período a uma Data** (Item 25) | `DATE_ADD(data_admissao, INTERVAL 1 YEAR)` | `data_admissao + INTERVAL '1 year'` | No Postgres usa-se o operador `+` com a string do intervalo entre aspas simples. |
| **Diferença em Dias entre Datas** (Itens 26 e 44) | `DATEDIFF(NOW(), data_admissao)` | `CURRENT_DATE - data_admissao` | Subtrair duas datas (`DATE`) no Postgres retorna diretamente um número inteiro (`INT`) com a quantidade de dias. |
| **Extrair Parte de Texto** (Item 35) | `SUBSTRING(nome, 1, 3)` | `SUBSTRING(nome FROM 1 FOR 3)` | O Postgres também aceita `SUBSTR(nome, 1, 3)` com vírgulas, mas `SUBSTRING` usa `FROM ... FOR`. |
| **Case Sensitivity no `LIKE`** (Itens 18 e 19) | `LIKE 'a%'` (ignora maiúsculas por padrão) | `LIKE 'A%'` (diferencia maiúsculas/minúsculas) | No Postgres, `LIKE` é *case-sensitive*. Para ignorar maiúsculas/minúsculas, usa-se `ILIKE`. |

--- 
### O que funciona exatamente igual nos dois bancos?
Todas as demais funções usadas no exercício são idênticas em ambos:

- Matemáticas: ABS(), ROUND(), CEIL(), FLOOR(), SQRT(), POWER(), % (módulo/resto).
 
- Texto: UPPER(), LOWER(), CONCAT(), CHAR_LENGTH(), TRIM().

- Agregação e Agrupamento: COUNT(), SUM(), AVG(), MAX(), MIN(), GROUP BY.

- Filtros e Data/Hora completa: BETWEEN, IN, IS NULL, IS NOT NULL, NOW().