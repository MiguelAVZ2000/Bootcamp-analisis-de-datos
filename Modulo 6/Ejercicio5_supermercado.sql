--A
SELECT d.numero_boleta, p.nombre, (d.cantidad * p.precio) AS monto_vendido
FROM "Detalle" d
JOIN "Productos" p ON d.codigo_producto = p.codigo;



--B
SELECT c.rut, c.nombre, COALESCE(SUM(d.cantidad * p.precio), 0) AS dinero_gastado
FROM "Clientes" c
LEFT JOIN "Boletas" b ON c.rut = b.rut_cliente
LEFT JOIN "Detalle" d ON b.numero = d.numero_boleta
LEFT JOIN "Productos" p ON d.codigo_producto = p.codigo
GROUP BY c.rut, c.nombre;



--C
SELECT b.numero, b.fecha, c.nombre, COALESCE(c.email, 'Sin información') AS email_cliente
FROM "Boletas" b
JOIN "Clientes" c ON b.rut_cliente = c.rut;



--D
SELECT p.nombre, COALESCE(COUNT(d.numero_boleta), 0) AS veces_vendido
FROM "Productos" p
LEFT JOIN "Detalle" d ON p.codigo = d.codigo_producto
GROUP BY p.nombre;


--E
SELECT p.nombre, COALESCE(SUM(d.cantidad), 0) AS unidades_vendidas
FROM "Productos" p
LEFT JOIN "Detalle" d ON p.codigo = d.codigo_producto
GROUP BY p.nombre;



--F
SELECT b.numero, b.fecha, c.rut, c.nombre, c.direccion, (p.precio * 0.19) AS iva, (p.precio + (p.precio * 0.19)) AS total
FROM "Boletas" b
JOIN "Clientes" c ON b.rut_cliente = c.rut
JOIN "Detalle" d ON b.numero = d.numero_boleta
JOIN "Productos" p ON d.codigo_producto = p.codigo
WHERE b.numero = '11';



--G
SELECT b.numero, c.nombre, COUNT(DISTINCT d.codigo_producto) AS productos_distintos, SUM(d.cantidad * p.precio) AS subtotal
FROM "Boletas" b
JOIN "Clientes" c ON b.rut_cliente = c.rut
JOIN "Detalle" d ON b.numero = d.numero_boleta
JOIN "Productos" p ON d.codigo_producto = p.codigo
GROUP BY b.numero, c.nombre
HAVING SUM(d.cantidad * p.precio) > 50000;
