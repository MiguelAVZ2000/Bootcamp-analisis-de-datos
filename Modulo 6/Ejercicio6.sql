--A
CREATE OR REPLACE FUNCTION empleados_por_departamento(X INT)
RETURNS TABLE(DEPARTMENT_ID VARCHAR, cantidad_empleados BIGINT) AS $$
DECLARE
    contador BIGINT;
BEGIN
    RAISE NOTICE 'Valor de X: %', X;
    
    RETURN QUERY
    SELECT subquery."DEPARTMENT_ID", subquery.cantidad_empleados
    FROM (
        SELECT "DEPARTMENT_ID", COUNT(*) AS cantidad_empleados
        FROM "EMPLOYEES"
        GROUP BY "DEPARTMENT_ID"
    ) AS subquery
    WHERE subquery.cantidad_empleados > X::BIGINT;
    
    contador := (SELECT COUNT(*) FROM "EMPLOYEES");
    RAISE NOTICE 'Total de empleados: %', contador;
END;
$$ LANGUAGE plpgsql;

SELECT * FROM empleados_por_departamento('2');


--B
CREATE OR REPLACE FUNCTION empleados_altos_salario(depto_no_trabajo INT, depto_salario INT)
RETURNS TABLE(empleado_nombre TEXT, empleado_salario NUMERIC) AS $$
BEGIN
    RETURN QUERY
    SELECT "FIRST_NAME" || ' ' || "LAST_NAME" AS empleado_nombre, "SALARY" AS empleado_salario
    FROM "EMPLOYEES" 
    WHERE "DEPARTMENT_ID"::VARCHAR <> depto_no_trabajo::VARCHAR
    AND "SALARY" > (SELECT MAX("SALARY") FROM "EMPLOYEES" WHERE "DEPARTMENT_ID" = CAST(depto_salario AS VARCHAR));
END;
$$ LANGUAGE plpgsql;


SELECT * FROM empleados_altos_salario(20, 80);



--C
CREATE OR REPLACE FUNCTION suma_enteros(a INT, b INT)
RETURNS INT AS $$
BEGIN
    RETURN a + b;
END;
$$ LANGUAGE plpgsql;


SELECT suma_enteros(15, 9)


--D
create table usuarios (
 nombre varchar(30),
 clave varchar(10)
);

CREATE OR REPLACE FUNCTION obtener_clave(nombre_usuario VARCHAR)
RETURNS VARCHAR AS $$
DECLARE
    clave_usuario VARCHAR;
BEGIN
    SELECT clave INTO clave_usuario
    FROM usuarios
    WHERE nombre = nombre_usuario;
    
    RETURN clave_usuario;
END;
$$ LANGUAGE plpgsql;

SELECT obtener_clave('Susana')

SELECT nombre, clave FROM usuarios
insert into usuarios (nombre, clave) values ('Marcelo','Boca');
insert into usuarios (nombre, clave) values ('JuanPerez','Juancito');
insert into usuarios (nombre, clave) values ('Susana','River');
insert into usuarios (nombre, clave) values ('Luis','River');