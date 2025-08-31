--A
SELECT SUM(d.cantidad * p.precio) AS valor_total
FROM "Detalle" d
JOIN "Productos" p ON d.codigo_producto = p.codigo;


--B
SELECT d.numero_boleta, SUM(d.cantidad * p.precio) AS total_por_boleta
FROM "Detalle" d
JOIN "Productos" p ON d.codigo_producto = p.codigo
GROUP BY d.numero_boleta;


--C
SELECT codigo, nombre, precio
FROM "Productos"
WHERE precio > (SELECT AVG(precio) FROM "Productos");


--D
SELECT numero_boleta, COUNT(DISTINCT codigo_producto) AS cantidad_productos_distintos
FROM "Detalle"
GROUP BY numero_boleta;



--E
SELECT numero_boleta, SUM(cantidad) AS total_unidades_compradas
FROM "Detalle"
GROUP BY numero_boleta;


--F
SELECT rut, nombre
FROM "Clientes"
WHERE rut NOT IN (SELECT DISTINCT rut_cliente FROM "Boletas");



--G
SELECT p.codigo, p.nombre, COALESCE(d.cantidad, 0) AS cantidad_vendida
FROM "Productos" p
LEFT JOIN "Detalle" d ON p.codigo = d.codigo_producto;
