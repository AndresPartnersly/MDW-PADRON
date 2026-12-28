--superadmin
--EXPRESION REGULAR LIMPIEZA ARCHIVOS
[^a-zA-Z0-9,;\s]

--superadmin
--EXPRESION REGULAR LIMPIEZA ARCHIVOS
--Buscar ;\r?$ y reemplazar por nada (esto quita las comas al final del archivo)


--CREACION TABLA TEMPORAL
CREATE TEMP TABLE temp_csv_upload (
    col1 text,
    col2 text,
    col3 text,
    col4 text,
	col5 text,
	col6 text,
	col7 text,
	col8 text,
	col9 text,
	col10 text,
	col11 text,
	col12 text
	);

--CARGA DE DATA EN TABLA TEMPORAL
copy temp_csv_upload (col1, col2, col3, col4, col5, col6, col7, col8, col9, col10, col11, col12) FROM '/tmp/PADRONES/SANTAFE/PARP_202701.txt' DELIMITER ';' ENCODING 'UTF8';

--INSECION DE TABLA TEMPORAL
INSERT INTO alicuota (id_tipo, cuit, razon_social, alicuota_percepcion, alicuota_retencion, periodo_desde, periodo_hasta)
SELECT 
	6 as id_tipo, 
	TRIM(col4) as cuit,
	TRIM(col12) as razon_social,
    REPLACE(TRIM(col8), ',', '.')::numeric percepcion,
    REPLACE(TRIM(col9), ',', '.')::numeric retencion,
	to_date((SUBSTRING(TRIM(col2), 5, 4)||'-'||SUBSTRING(TRIM(col2), 3, 2)||'-'||SUBSTRING(TRIM(col2), 1, 2)),'yyyy-mm-dd') periodo_desde,
	to_date((SUBSTRING(TRIM(col3), 5, 4)||'-'||SUBSTRING(TRIM(col3), 3, 2)||'-'||SUBSTRING(TRIM(col3), 1, 2)),'yyyy-mm-dd') periodo_hasta
FROM temp_csv_upload;

SELECT count(id) FROM public.alicuota where periodo_desde = '01-01-2027' and id_tipo=6