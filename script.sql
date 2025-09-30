-- cursor para atualizar campos e remover linhas
-- opera de cima para baixo e de baixo para cima
-- de cima para baixo: remover todas as tuplas em que video_count é desconhecido
-- de baixo para cima: exibir as tuplas remanescentes
DO $$
DECLARE
	--1. Declaração do cursor
	cur_delete REFCURSOR;
	tupla RECORD;
BEGIN
	--2 Abertura
	--scroll viabiliza a navegação de baixo para cima
	OPEN cur_delete SCROLL FOR
	SELECT * FROM tb_top_youtubers;
	LOOP
		--3. Recuperação dos dados de interesse
		FETCH cur_delete INTO tupla;
		EXIT WHEN NOT FOUND;
		IF tupla.video_count IS NULL THEN
			DELETE FROM	tb_top_youtubers WHERE CURRENT OF cur_delete;
		END IF;
	END LOOP;
	LOOP
		FETCH BACKWARD FROM cur_delete INTO tupla;
		EXIT WHEN NOT FOUND;
		RAISE NOTICE '%', tupla;
	END LOOP;
	CLOSE cur_delete;
END;
$$


--cursor com parâmetros nomeados e posicionais (pela ordem)
-- DO $$
-- DECLARE
-- 	v_ano INT := 2010;
-- 	v_inscritos INT := 60000000;
-- 	cur_ano_inscritos CURSOR(ano INT, inscritos INT) FOR 
-- 	SELECT youtuber FROM tb_top_youtubers
-- 	WHERE started >= ano AND subscribers >= inscritos;
-- 	v_youtuber VARCHAR(200);
-- BEGIN
-- 	--passando argumentos pela ordem, de maneira posicional
-- 	--OPEN cur_ano_inscritos(v_ano, v_inscritos);
-- 	--passando argumentos por nome
-- 	-- OPEN cur_ano_inscritos(ano := v_ano, inscritos := v_inscritos );
-- 	-- OPEN cur_ano_inscritos(inscritos := v_inscritos, ano := v_ano);
-- 	--errado:
-- 	-- OPEN cur_ano_inscritos(v_inscritos, v_ano);
-- 	OPEN cur_ano_inscritos(inscritos := v_inscritos, ano := v_ano);
-- 	LOOP
-- 		FETCH cur_ano_inscritos INTO v_youtuber;
-- 		EXIT WHEN NOT FOUND;
-- 		RAISE NOTICE '%', v_youtuber;
-- 	END LOOP;
-- 	CLOSE cur_ano_inscritos;
-- END;
-- $$


--30 segundos: resolva o mesmo problema da 2.7 usando um cursor não vinculado de query dinâmica com a combinação LOOP/EXIT WHEN NOT FOUND


--2.7
--cursor vinculado (bound)
-- DO $$
-- DECLARE
-- 	--1. declaração do cursor
-- 	--cursor vinculado
-- 	cur_nomes_e_inscritos CURSOR FOR
-- 	SELECT youtuber, subscribers FROM tb_top_youtubers;
-- 	tupla RECORD;
-- 	resultado TEXT DEFAULT '';
-- BEGIN
-- 	--2. Abertura do cursor
-- 	OPEN cur_nomes_e_inscritos;
-- 	--3. Recuperação dos dados
-- 	FETCH cur_nomes_e_inscritos INTO tupla;
-- 	WHILE FOUND LOOP
-- 		resultado := resultado || tupla.youtuber || ':' || tupla.subscribers || ',';
-- 		--3. Recuperação dos dados
-- 		FETCH cur_nomes_e_inscritos INTO tupla;
-- 	END LOOP;
-- 	--4. Fechamento do cursor
-- 	CLOSE cur_nomes_e_inscritos;
-- 	RAISE NOTICE '%', resultado;
-- END;
-- $$

-- -- cursor não vinculado de query dinâmica
-- DO $$
-- DECLARE
-- 	--1. Declaração do cursor não vinculado
-- 	cur_nomes_a_partir_de REFCURSOR;
-- 	v_youtuber VARCHAR(200);
-- 	v_ano INT := 2015;
-- 	v_nome_tabela VARCHAR(200) := 'tb_top_youtubers';
-- BEGIN
-- 	--2. Abertura do cursor
-- 	OPEN cur_nomes_a_partir_de FOR EXECUTE
-- 		format(
-- 			'
-- 				SELECT youtuber FROM %s WHERE started >= $1
-- 			',
-- 			v_nome_tabela
-- 		)USING v_ano;
-- 	LOOP
-- 		--3. Recuperação de dados
-- 		FETCH cur_nomes_a_partir_de INTO v_youtuber;
-- 		EXIT WHEN NOT FOUND;
-- 		RAISE NOTICE '%', v_youtuber;
-- 	END LOOP;
-- 	--4. Fechamento do cursor
-- 	CLOSE cur_nomes_a_partir_de;
-- END;
-- $$


-- DO $$
-- DECLARE
-- 	--1. Declaração do cursor
-- 	--esse é um cursor não vinculado (unbound)
-- 	cur_nomes_youtubers REFCURSOR;
-- 	v_youtuber VARCHAR(200);
-- BEGIN
-- 	--2. Abertura
-- 	OPEN cur_nomes_youtubers FOR
-- 		SELECT youtuber FROM tb_top_youtubers;
-- 	LOOP
-- 		--3. Recuperação dos dados de interesse
-- 		FETCH cur_nomes_youtubers INTO v_youtuber;
-- 		EXIT WHEN NOT FOUND;
-- 		RAISE NOTICE '%', v_youtuber;
-- 	END LOOP;
-- 	--4. Fechamento
-- 	CLOSE cur_nomes_youtubers;
-- END;
-- $$

-- SELECT * FROM tb_top_youtubers;
-- CREATE TABLE tb_top_youtubers(
-- 	cod_top_youtubers SERIAL PRIMARY KEY,
-- 	rank INT,
-- 	youtuber VARCHAR(200),
-- 	subscribers INT,
-- 	video_views VARCHAR(200),
-- 	video_count INT,
-- 	category VARCHAR(200),
-- 	started INT
-- );