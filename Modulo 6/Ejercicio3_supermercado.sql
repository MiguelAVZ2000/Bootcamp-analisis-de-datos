--A
SELECT nombre, direccion
	FROM "Clientes";
	
--B	
SELECT codigo, nombre, precio
	FROM "Productos" 
	WHERE precio > 1000;
	
--C	
SELECT *
	FROM "Clientes" 
	WHERE email IS NOT NULL;
	
--D
SELECT numero, fecha
	FROM "Boletas"
	WHERE TO_CHAR(fecha, 'YYYY') = '2023'
	AND TO_CHAR(fecha, 'MM') = '11'
	AND TO_CHAR(fecha, 'DD') BETWEEN '16' AND '30';

--E
SELECT COUNT(*) AS total_clientes
	FROM public."Clientes";

--F
SELECT codigo, nombre, precio
	FROM "Productos"
	ORDER BY precio DESC
	LIMIT 1;
	
SELECT codigo, nombre, precio
	FROM "Productos"
	ORDER BY precio ASC
	LIMIT 1;

--G
SELECT AVG(cantidad) AS promedio_unidades_vendidas
	FROM "Detalle";

--H
SELECT rut_cliente, COUNT(*) AS cantidad_boletas
	FROM "Boletas"
	GROUP BY rut_cliente;

--I
SELECT codigo, nombre
	FROM "Productos"
	WHERE nombre NOT LIKE '%o%';

--J
SELECT numero, fecha
FROM (
    SELECT numero, fecha,
        ROW_NUMBER() OVER () AS fila
    FROM "Boletas"
	) sub
	WHERE fila % 2 = 0;

--K
SELECT rut AS rut_cliente, nombre AS nombre_cliente, direccion, email, telefono
	FROM public."Clientes"
	WHERE nombre IS NOT NULL
	AND direccion IS NOT NULL
	AND email IS NOT NULL
	AND telefono IS NOT NULL
	ORDER BY rut_cliente;

--L
SELECT codigo, nombre, precio, (precio * 0.19) AS iva_producto
	FROM public."Productos";

--M
SELECT rut, nombre, fecha_nacimiento, Age(fecha_nacimiento) AS edad
	FROM public."Clientes";

--N
SELECT rut,
    CASE WHEN nombre IS NULL THEN 'Sin Información' ELSE nombre END AS nombre,
    CASE WHEN direccion IS NULL THEN 'Sin Información' ELSE direccion END AS direccion,
    CASE WHEN email IS NULL THEN 'Sin Información' ELSE email END AS email,
    CASE WHEN CAST(telefono AS CHAR) IS NULL THEN 'Sin Información' ELSE CAST(telefono AS CHAR) END AS telefono
FROM public."Clientes";

--O
SELECT MAX(cantidad) AS max_unidades_vendidas
FROM public."Detalle";

--P
SELECT SUBSTRING(rut, 1, 1) AS primer_digito_rut, COUNT(*) AS cantidad_clientes
	FROM public."Clientes"
	GROUP BY primer_digito_rut;

--Q
SELECT AVG(cantidad) AS cantidad_promedio_productos
FROM public."Detalle"
GROUP BY numero_boleta
HAVING SUM(cantidad) > 5;
