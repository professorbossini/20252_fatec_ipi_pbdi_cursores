-- cursor não vinculado de query dinâmica
DO $$
DECLARE
	--1. Declaração do cursor não vinculado
	cur_nomes_a_partir_de REFCURSOR;
	v_youtuber VARCHAR(200);
	v_ano INT := 2015;
	v_nome_tabela VARCHAR(200) := 'tb_top_youtubers';
BEGIN
	--2. Abertura do cursor
	OPEN cur_nomes_a_partir_de FOR EXECUTE
		format(
			'
				SELECT youtuber FROM %s WHERE started >= $1
			',
			v_nome_tabela
		)USING v_ano;
	LOOP
		--3. Recuperação de dados
		FETCH cur_nomes_a_partir_de INTO v_youtuber;
		EXIT WHEN NOT FOUND;
		RAISE NOTICE '%', v_youtuber;
	END LOOP;
	--4. Fechamento do cursor
	CLOSE cur_nomes_a_partir_de;
END;
$$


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