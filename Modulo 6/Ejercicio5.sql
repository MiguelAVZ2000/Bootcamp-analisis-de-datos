--A
SELECT 
    E."EMPLOYEE_ID" AS "Código",
    E."FIRST_NAME" AS "Nombre Empleado",
    E."LAST_NAME" AS "Apellido Empleado",
    M."FIRST_NAME" AS "Nombre Jefe",
    M."LAST_NAME" AS "Apellido Jefe"
FROM 
    "EMPLOYEES" E
LEFT JOIN 
    "EMPLOYEES" M ON E."MANAGER_ID" = M."EMPLOYEE_ID";


--B
SELECT 
    R."REGION_ID" AS "Código Región",
    R."REGION_NAME" AS "Nombre Región",
    P."COUNTRY_NAME" AS "Nombre País"
FROM 
    "REGIONS" R
JOIN 
    "COUNTRIES" P ON R."REGION_ID" = P."REGION_ID";


--C
SELECT 
    E."EMPLOYEE_ID" AS "Código",
    E."LAST_NAME" AS "Apellido",
    E."FIRST_NAME" AS "Nombre",
    JH."STAR_DATE" AS "Inicio",
    JH."END_DATE" AS "Fin"
FROM 
    "EMPLOYEES" E
JOIN 
    "JOB_HISTORY" JH ON E."EMPLOYEE_ID" = JH."EMPLOYEE_ID";



--D
SELECT 
    J."JOB_TITLE" AS "Nombre del Trabajo",
    E."SALARY" AS "Salario"
FROM 
    "EMPLOYEES" E
JOIN 
    "JOBS" J ON E."JOB_ID" = J."JOB_ID"
WHERE 
    E."MANAGER_ID" IN ('100', '125') AND E."SALARY" > 6.000;




--F
SELECT 
    "EMPLOYEE_ID" AS "Código",
    "LAST_NAME" || ', ' || "FIRST_NAME" AS "Nombres",
    UPPER("EMAIL") || '@eisi.ues.edu.sv' AS "Email",
    CASE 
        WHEN LENGTH("PHONE_NUMBER") = 12 THEN '(' || SUBSTRING("PHONE_NUMBER" FROM 1 FOR 3) || ')-' || SUBSTRING("PHONE_NUMBER" FROM 5 FOR 3) || '-' || SUBSTRING("PHONE_NUMBER" FROM 9)
        WHEN LENGTH("PHONE_NUMBER") = 18 THEN '(' || SUBSTRING("PHONE_NUMBER" FROM 1 FOR 3) || ')-' || SUBSTRING("PHONE_NUMBER" FROM 5 FOR 2) || '-' || SUBSTRING("PHONE_NUMBER" FROM 8 FOR 4) || '-' || SUBSTRING("PHONE_NUMBER" FROM 13)
        ELSE "PHONE_NUMBER"
    END AS "Teléfono"
FROM 
    "EMPLOYEES"
ORDER BY 
    "EMPLOYEE_ID";

