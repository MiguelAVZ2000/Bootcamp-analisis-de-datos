/*3 Revisar los datos de cada tabla mediante un SELECT * */
SELECT * FROM "Discos";
SELECT * FROM "Formatos";
SELECT * FROM "Autores";
SELECT * FROM "Generos";
SELECT * FROM "Productos";

/*4 Existe un disco repetido en la tabla “Discos”. Crear una Query para
detectarlo. Cuál es?*/
SELECT nombre, COUNT(*) AS cantidad
FROM "Discos"
GROUP BY nombre
HAVING COUNT(*) > 1;


/*5 Ahora que sabemos qué disco está repetido, cómo sabremos cual
eliminar? Crear una Query para analizar este punto.*/
SELECT nombre, COUNT(*) AS cantidad
FROM "Discos"
GROUP BY nombre
HAVING COUNT(*) > 1;

/*6 Según el análisis de la pregunta anterior, elimine el disco repetido.*/
DELETE FROM Discos
WHERE nombre = 'Californication'
LIMIT 1;

/*7 ¿Cuantos discos hay?*/
SELECT COUNT(*) AS total_discos
FROM "Discos";


/*8 Cree una lista de artistas, y entregue la cantidad de discos de cada uno.*/
SELECT A.nombre AS nombre_artista, COUNT(D.nombre) AS cantidad_discos
FROM "Autores" AS A
JOIN "Discos" AS D ON A.id = D."idAutor"
GROUP BY A.nombre;


/*9 Crear una lista de géneros, indicando la cantidad de discos que
pertenecen a cada uno. Si hay géneros que no tienen discos, debe
aparecer un 0.*/
SELECT G.nombre AS nombre_genero, COALESCE(COUNT(D.nombre), 0) AS cantidad_discos
FROM "Generos" AS G
LEFT JOIN "Discos" AS D ON G.id = D."idGenero" 
GROUP BY G.nombre;

/*10 Indique cuantos discos distintos hay en bodega (sin importar el
formato)*/
SELECT COUNT(DISTINCT P."idDisco") AS cantidad_discos_en_bodega
FROM "Productos" AS P
JOIN "Discos" AS D ON P."idDisco" = D.id

/*11 ¿Cual es, en promedio, el formato más caro?*/
SELECT P."idFormato", AVG(precio) AS precio_promedio
FROM "Productos" AS P
GROUP BY P."idFormato"
ORDER BY precio_promedio DESC
LIMIT 1;

/*12 Indique cual es el disco más caro que esté en formato vinilo y que sea
de rock.*/
SELECT D.nombre AS nombre_disco, P.precio AS precio
FROM "Discos" AS D
JOIN "Productos" AS P ON D.id = P."idDisco"
WHERE D."idGenero" = (SELECT id FROM "Generos" WHERE nombre = 'Rock')
AND P."idFormato" = (SELECT id FROM "Formatos" WHERE nombre = 'Vinilo')
ORDER BY P.precio DESC
LIMIT 1;


/*13 Crear una lista de cada producto, indicando el nombre, el género, el
artista, el formato, el precio y el stock. Ordenado de más caro a más
barato y por formato.*/
SELECT D.nombre AS nombre_disco, G.nombre AS genero, A.nombre AS artista, F.nombre AS formato, P.precio, P.stock
FROM "Discos" AS D
JOIN "Productos" AS P ON D.id = P."idDisco"
JOIN "Generos" AS G ON D."idGenero" = G.id
JOIN "Autores" AS A ON D."idAutor" = A.id
JOIN "Formatos" AS F ON P."idFormato" = F.id
ORDER BY P.precio DESC, F.nombre;

/*14 ¿Cuál es el disco que más se repite en los productos?*/
SELECT P."idDisco", COUNT(*) AS cantidad
FROM "Productos" AS P
GROUP BY P."idDisco"
ORDER BY cantidad DESC
LIMIT 1;

/*15 Indique cuales son los artistas que se formaron en los años 80 y
cuanto suman sus productos e bodega. ¿Cuál es el que más dinero
valen sus productos almacenados?*/
SELECT A.nombre AS nombre_artista, SUM(P.precio) AS valor_productos_en_bodega
FROM "Autores" AS A
JOIN "Discos" AS D ON A.id = D."idAutor"
JOIN "Productos" AS P ON D.id = P."idDisco"
WHERE EXTRACT(YEAR FROM A."fechaFormacion") BETWEEN 1980 AND 1989
GROUP BY A.nombre
ORDER BY valor_productos_en_bodega DESC
LIMIT 1;

/*16 ¿Cuál es el valor de toda la bodega, sin considerar el dinero de los
productos digitales?*/
SELECT SUM(P.precio * P.stock) AS dinero_perdido
FROM "Productos" AS P
JOIN "Discos" AS D ON P."idDisco" = D.id
JOIN "Autores" AS A ON D."idAutor" = A.id
WHERE A.nombre IN ('Red Hot Chili Peppers', 'Guns N\Roses')
AND P."idFormato" = (SELECT id FROM "Formatos" WHERE nombre = 'CD');

/*17 Un ladrón entró a la bodega y se llevó todos los cd de red hot chili
peppers y guns n roses del estante. ¿Cuánto dinero perdió el negocio?
*/
SELECT SUM(P.precio * P.stock) AS valor_total_bodega
FROM "Productos" AS P
JOIN "Formatos" AS F ON P."idFormato" = F.id
WHERE F.nombre != 'digital';


/*18 Se está pensando en comprar más material para la bodega y así
diversificar la colección. ¿De qué géneros musicales debería
comprarse? Al mismo tiempo, se quiere liquidar stock. ¿Qué productos
debería liquidarse?*/

/*para que tener mas variedad deben comprarse discos de generos que no tengan 
stock y liquidar los discos que tengan sobrestock*/ 

-- Géneros musicales que no tienen stock en la bodega
SELECT G.nombre AS genero_con_menos_stock, COALESCE(SUM(P.stock), 0) AS total_stock
FROM "Generos" AS G
LEFT JOIN "Discos" AS D ON G.id = D."idGenero"
LEFT JOIN "Productos" AS P ON D.id = P."idDisco"
GROUP BY G.nombre
ORDER BY total_stock
LIMIT 5;


-- Discos que tienen sobrestock
SELECT D.nombre AS nombre_disco, P.stock AS stock_actual
FROM "Discos" AS D
JOIN "Productos" AS P ON D.id = P."idDisco"
WHERE P.stock > (SELECT AVG(stock) FROM "Productos");
