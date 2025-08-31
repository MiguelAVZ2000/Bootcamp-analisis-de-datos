--A
CREATE OR REPLACE FUNCTION unidades_vendidas(codigo_producto_input INTEGER)
RETURNS INTEGER AS $$
DECLARE
    total_vendido INTEGER;
BEGIN
    SELECT SUM(cantidad) INTO total_vendido
    FROM "Detalle"
    WHERE codigo_producto = CAST(codigo_producto_input AS VARCHAR);
    
    RETURN COALESCE(total_vendido, 0);
END;
$$ LANGUAGE plpgsql;

SELECT unidades_vendidas(101) 




--B
CREATE OR REPLACE FUNCTION datos_boleta(numero_boleta_input INT)
RETURNS TABLE(nombre VARCHAR, fecha DATE, subtotal NUMERIC, iva NUMERIC, total NUMERIC) AS $$
BEGIN
    RETURN QUERY
    SELECT c.nombre, b.fecha, 
           CAST(SUM(p.precio) AS NUMERIC) AS subtotal, 
           CAST(SUM(p.precio * 0.19) AS NUMERIC) AS iva, 
           CAST(SUM(p.precio + (p.precio * 0.19)) AS NUMERIC) AS total
    FROM "Boletas" b
    JOIN "Clientes" c ON b.rut_cliente = c.rut
    JOIN "Detalle" d ON b.numero = d.numero_boleta
	JOIN "Productos" p ON d.codigo_producto = p.codigo
    WHERE b.numero = CAST(numero_boleta_input AS VARCHAR)
    GROUP BY c.nombre, b.fecha;
END;
$$ LANGUAGE plpgsql;

SELECT datos_boleta(1)



--C
CREATE OR REPLACE FUNCTION monto_vendido_entre_fechas(fecha_inicial DATE, fecha_final DATE)
RETURNS NUMERIC AS $$
DECLARE
    monto_total NUMERIC;
BEGIN
    IF fecha_final < fecha_inicial THEN
        RAISE EXCEPTION 'La fecha final debe ser mayor a la fecha inicial';
    ELSE
        SELECT COALESCE(SUM(p.precio), 0) INTO monto_total
        FROM "Productos" p
        JOIN "Detalle" d ON p.codigo = d.codigo_producto
        JOIN "Boletas" b ON d.numero_boleta = b.numero
        WHERE b.fecha BETWEEN fecha_inicial AND fecha_final;
    END IF;
    
    RETURN monto_total;
END;
$$ LANGUAGE plpgsql;

SELECT monto_vendido_entre_fechas('2023-01-01'::DATE, '2023-12-31'::DATE);


--D
CREATE OR REPLACE FUNCTION ha_comprado(rut_cliente_input VARCHAR)
RETURNS VARCHAR AS $$
DECLARE
    contador INT;
    resultado VARCHAR;
BEGIN
    SELECT COUNT(*) INTO contador
    FROM "Boletas"
    WHERE rut_cliente = rut_cliente_input;

    IF contador > 0 THEN
        resultado := 'SI';
    ELSE
        resultado := 'NO';
    END IF;

    RETURN resultado;
END;
$$ LANGUAGE plpgsql;

SELECT ha_comprado('12345678-9'); --ejemplo SI--
SELECT ha_comprado('12345678-6'); --ejemplo NO--


--E
CREATE OR REPLACE FUNCTION ingresar_producto(codigo_input VARCHAR, nombre_input VARCHAR, precio_input INT)
RETURNS VARCHAR AS $$
DECLARE
    resultado VARCHAR;
BEGIN
    IF EXISTS (SELECT 1 FROM "Productos" WHERE codigo = codigo_input OR nombre = nombre_input) THEN
        resultado := 'Ya existe producto';
    ELSE
        INSERT INTO "Productos" (codigo, nombre, precio)
        VALUES (codigo_input, nombre_input, precio_input);
        resultado := 'Producto ingresado con éxito';
    END IF;

    RETURN resultado;
END;
$$ LANGUAGE plpgsql;

SELECT ingresar_producto('999', 'Jalea', 2500);
