-- Querys Streaming Musical
 
-- 1. Listar todas las canciones con el nombre de su album y artista
SELECT c.titulo AS cancion, a.titulo AS album, ar.nombre AS artista
FROM canciones c
JOIN albumes a ON c.id_album = a.id_album
JOIN artistas ar ON a.id_artista = ar.id_artista;
 
-- 2. Mostrar usuarios y el plan al que estan suscritos
SELECT u.nombre AS usuario, p.nombre AS plan
FROM usuarios u
JOIN suscripciones s ON u.id_usuario = s.id_usuario
JOIN planes p ON s.id_plan = p.id_plan;
 
-- 3. Ver playlists de cada usuario junto con cuantas canciones contiene
SELECT u.nombre AS usuario, pl.nombre AS playlist, COUNT(pc.id_cancion) AS total_canciones
FROM playlists pl
JOIN usuarios u ON pl.id_usuario = u.id_usuario
LEFT JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
GROUP BY u.nombre, pl.nombre;
 
-- 4. Listar historial de reproduccion con nombre de usuario y cancion
SELECT u.nombre AS usuario, c.titulo AS cancion, h.fecha_reproduccion
FROM historial_reproduccion h
JOIN usuarios u ON h.id_usuario = u.id_usuario
JOIN canciones c ON h.id_cancion = c.id_cancion;
 
-- 5. Mostrar canciones y si tienen likes, junto con el usuario que dio like
SELECT c.titulo AS cancion, u.nombre AS usuario_like
FROM canciones c
LEFT JOIN likes l ON c.id_cancion = l.id_cancion
LEFT JOIN usuarios u ON l.id_usuario = u.id_usuario;
 
-- 6. Usuarios que tienen mas de 1 playlist
SELECT u.nombre, COUNT(pl.id_playlist) AS total_playlists
FROM usuarios u
JOIN playlists pl ON u.id_usuario = pl.id_usuario
GROUP BY u.nombre
HAVING COUNT(pl.id_playlist) > 1;
 
-- 7. Canciones con mas reproducciones que el promedio global
SELECT c.titulo, c.reproducciones
FROM canciones c
WHERE c.reproducciones > (SELECT AVG(reproducciones) FROM canciones);
 
-- 8. Artistas con al menos un album que tenga mas de 3 canciones
SELECT DISTINCT ar.nombre AS artista
FROM artistas ar
JOIN albumes a ON ar.id_artista = a.id_artista
JOIN canciones c ON a.id_album = c.id_album
GROUP BY ar.nombre, a.titulo
HAVING COUNT(c.id_cancion) > 3;
 
-- 9. Usuarios que dieron like a la cancion mas popular
SELECT DISTINCT u.nombre
FROM usuarios u
JOIN likes l ON u.id_usuario = l.id_usuario
WHERE l.id_cancion = (
    SELECT id_cancion
    FROM canciones
    ORDER BY reproducciones DESC
    LIMIT 1
);
 
-- 10. Canciones reproducidas por mas de 2 usuarios distintos
SELECT c.titulo, COUNT(DISTINCT h.id_usuario) AS usuarios_distintos
FROM canciones c
INNER JOIN historial_reproduccion h ON c.id_cancion = h.id_cancion
GROUP BY c.titulo
HAVING COUNT(DISTINCT h.id_usuario) > 2;

-- 11. Top 5 canciones más reproducidas
SELECT titulo AS cancion, reproducciones
FROM canciones
ORDER BY reproducciones DESC
LIMIT 5;
 
-- 12. Cantidad total de likes por artista
SELECT ar.nombre AS artista, COUNT(l.id_like) AS total_likes
FROM artistas ar
INNER JOIN albumes al ON ar.id_artista = al.id_artista
INNER JOIN canciones c ON al.id_album = c.id_album
LEFT JOIN likes l ON c.id_cancion = l.id_cancion
GROUP BY ar.nombre;
 
-- 13. Promedio de duracion de canciones por genero
SELECT a.genero AS genero, AVG(TIME_TO_SEC(c.duracion)/60) AS duracion_promedio_minutos
FROM canciones c
INNER JOIN albumes a ON c.id_album = a.id_album
GROUP BY a.genero;
 
-- 14. Numero de usuarios suscritos a cada plan
SELECT p.nombre AS plan, COUNT(s.id_usuario) AS total_usuarios
FROM planes p
LEFT JOIN suscripciones s ON p.id_plan = s.id_plan
GROUP BY p.nombre;
 
-- 15. El usuario con más reproducciones en el historial
SELECT u.nombre AS usuario, COUNT(h.id_historial) AS total_reproducciones
FROM historial_reproduccion h
INNER JOIN usuarios u ON h.id_usuario = u.id_usuario
GROUP BY u.nombre
ORDER BY total_reproducciones DESC
LIMIT 1;
 
-- 16. Las 10 canciones más reproducidas
SELECT titulo AS cancion, reproducciones
FROM canciones
ORDER BY reproducciones DESC
LIMIT 10;
 
-- 17. Usuarios que tienen plan activo
SELECT u.nombre AS usuario, p.nombre AS plan
FROM usuarios u
INNER JOIN suscripciones s ON u.id_usuario = s.id_usuario
INNER JOIN planes p ON s.id_plan = p.id_plan
WHERE s.estado = 'Activa';
 
-- 18. Listar las playlists con su cantidad respectiva de canciones
SELECT pl.nombre AS playlist, COUNT(pc.id_cancion) AS total_canciones
FROM playlists pl
LEFT JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
GROUP BY pl.nombre;
 
-- 19. Listar las canciones reproducidas el ultimo mes
SELECT c.titulo AS cancion, h.fecha_reproduccion
FROM historial_reproduccion h
INNER JOIN canciones c ON h.id_cancion = c.id_cancion
WHERE h.fecha_reproduccion >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH);
 
-- 20. Usuarios que escucharon un mismo artista más de 2 veces
SELECT u.nombre AS usuario, ar.nombre AS artista, COUNT(h.id_historial) AS veces_escuchado
FROM historial_reproduccion h
INNER JOIN usuarios u ON h.id_usuario = u.id_usuario
INNER JOIN canciones c ON h.id_cancion = c.id_cancion
INNER JOIN albumes al ON c.id_album = al.id_album
INNER JOIN artistas ar ON al.id_artista = ar.id_artista
GROUP BY u.nombre, ar.nombre
HAVING COUNT(h.id_historial) > 2;

-- 21. Canciones con duracion mayor al promedio
SELECT titulo AS cancion, duracion
FROM canciones
WHERE duracion > (SELECT SEC_TO_TIME(AVG(TIME_TO_SEC(duracion))) FROM canciones);
 
-- 22. Album con mas reproducciones totales
SELECT al.titulo AS album, ar.nombre AS artista, SUM(c.reproducciones) AS total_reproducciones
FROM albumes al
INNER JOIN canciones c ON al.id_album = c.id_album
INNER JOIN artistas ar ON al.id_artista = ar.id_artista
GROUP BY al.id_album
ORDER BY total_reproducciones DESC
LIMIT 1;
 
-- 23. Genero musical mas popular segun reproducciones
SELECT al.genero AS genero, SUM(c.reproducciones) AS total_reproducciones
FROM albumes al
INNER JOIN canciones c ON al.id_album = c.id_album
GROUP BY al.genero
ORDER BY total_reproducciones DESC
LIMIT 1;
 
-- 24. Usuario con mas likes dados
SELECT u.nombre AS usuario, COUNT(l.id_like) AS total_likes
FROM usuarios u
INNER JOIN likes l ON u.id_usuario = l.id_usuario
GROUP BY u.id_usuario
ORDER BY total_likes DESC;
 
-- 25. Canciones que nunca han sido reproducidas
SELECT c.titulo AS cancion
FROM canciones c
LEFT JOIN historial_reproduccion h ON c.id_cancion = h.id_cancion
WHERE h.id_historial IS NULL;
 
-- 26. Playlists con canciones de mas de 2 generos diferentes
SELECT pl.nombre AS playlist, COUNT(DISTINCT al.genero) AS total_generos
FROM playlists pl
INNER JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
INNER JOIN canciones c ON pc.id_cancion = c.id_cancion
INNER JOIN albumes al ON c.id_album = al.id_album
GROUP BY pl.id_playlist
HAVING COUNT(DISTINCT al.genero) > 2;
 
-- 27. Usuarios que escucharon canciones de al menos 3 artistas distintos
SELECT u.nombre AS usuario, COUNT(DISTINCT ar.id_artista) AS artistas_escuchados
FROM historial_reproduccion h
INNER JOIN usuarios u ON h.id_usuario = u.id_usuario
INNER JOIN canciones c ON h.id_cancion = c.id_cancion
INNER JOIN albumes al ON c.id_album = al.id_album
INNER JOIN artistas ar ON al.id_artista = ar.id_artista
GROUP BY u.id_usuario
HAVING COUNT(DISTINCT ar.id_artista) >= 3;

-- 28. Ranking de artistas por numero de oyentes unicos
SELECT ar.nombre AS artista, COUNT(DISTINCT h.id_usuario) AS oyentes_unicos
FROM historial_reproduccion h
INNER JOIN canciones c ON h.id_cancion = c.id_cancion
INNER JOIN albumes al ON c.id_album = al.id_album
INNER JOIN artistas ar ON al.id_artista = ar.id_artista
GROUP BY ar.id_artista
ORDER BY oyentes_unicos DESC;
 
-- 29. Plan con mayor ingreso generado (precio * suscriptores)
SELECT p.nombre AS plan, SUM(p.precio) AS ingreso_total
FROM planes p
INNER JOIN suscripciones s ON p.id_plan = s.id_plan
WHERE s.estado = 'Activa'
GROUP BY p.id_plan
ORDER BY ingreso_total DESC
LIMIT 1;
 
-- 30. Canciones agregadas a playlists en los ultimos 7 dias
SELECT c.titulo AS cancion, pl.nombre AS playlist, pc.id_playlist AS fecha_agregado 
FROM playlist_canciones pc
INNER JOIN canciones c ON pc.id_cancion = c.id_cancion
INNER JOIN playlists pl ON pc.id_playlist = pl.id_playlist
WHERE pl.fecha_creacion >= DATE_SUB(CURDATE(), INTERVAL 7 DAY);

-- 31. Listar los 5 artistas con mayor cantidad de canciones en la plataforma
SELECT ar.nombre AS artista, COUNT(c.id_cancion) AS total_canciones
FROM artistas ar
INNER JOIN albumes al ON ar.id_artista = al.id_artista
INNER JOIN canciones c ON al.id_album = c.id_album
GROUP BY ar.id_artista
ORDER BY total_canciones DESC
LIMIT 5;
 
-- 32. Mostrar los albumes lanzados despues del año 2020 junto con su artista
SELECT al.titulo AS album, ar.nombre AS artista, al.fecha_lanzamiento
FROM albumes al
INNER JOIN artistas ar ON al.id_artista = ar.id_artista
WHERE al.fecha_lanzamiento > '2020-12-31';
 
-- 33. Obtener los usuarios que nunca han creado una playlist
SELECT u.nombre AS usuario
FROM usuarios u
LEFT JOIN playlists pl ON u.id_usuario = pl.id_usuario
WHERE pl.id_playlist IS NULL;
 
-- 34. Mostrar las canciones que aparecen en mas de 2 playlists distintas
SELECT c.titulo AS cancion, COUNT(DISTINCT pc.id_playlist) AS total_playlists
FROM canciones c
INNER JOIN playlist_canciones pc ON c.id_cancion = pc.id_cancion
GROUP BY c.id_cancion
HAVING COUNT(DISTINCT pc.id_playlist) > 2;
 
-- 35. Listar los artistas que tienen canciones con mas de 1000 reproducciones
SELECT DISTINCT ar.nombre AS artista
FROM artistas ar
INNER JOIN albumes al ON ar.id_artista = al.id_artista
INNER JOIN canciones c ON al.id_album = c.id_album
WHERE c.reproducciones > 1000;
 
-- 36. Mostrar el top 3 de usuarios con mas canciones reproducidas en total
SELECT u.nombre AS usuario, COUNT(h.id_historial) AS total_reproducciones
FROM usuarios u
INNER JOIN historial_reproduccion h ON u.id_usuario = h.id_usuario
GROUP BY u.id_usuario
ORDER BY total_reproducciones DESC
LIMIT 3;
 
-- 37. Listar las playlists que contienen al menos una cancion de cada genero musical
SELECT pl.nombre AS playlist
FROM playlists pl
INNER JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
INNER JOIN canciones c ON pc.id_cancion = c.id_cancion
INNER JOIN albumes al ON c.id_album = al.id_album
GROUP BY pl.id_playlist
HAVING COUNT(DISTINCT al.genero) = (SELECT COUNT(DISTINCT genero) FROM albumes);
 
-- 38. Mostrar los usuarios que tienen una suscripcion vencida
SELECT u.nombre AS usuario, s.estado, p.nombre AS plan
FROM usuarios u
INNER JOIN suscripciones s ON u.id_usuario = s.id_usuario
INNER JOIN planes p ON s.id_plan = p.id_plan
WHERE s.estado = 'Expirada';
 
-- 39. Listar canciones que recibieron likes de mas de 3 usuarios diferentes
SELECT c.titulo AS cancion, COUNT(DISTINCT l.id_usuario) AS total_usuarios
FROM canciones c
INNER JOIN likes l ON c.id_cancion = l.id_cancion
GROUP BY c.id_cancion
HAVING COUNT(DISTINCT l.id_usuario) > 3;
 
-- 40. Mostrar los albumes con la duracion promedio de sus canciones
SELECT al.titulo AS album, ar.nombre AS artista, SEC_TO_TIME(AVG(TIME_TO_SEC(c.duracion))) AS duracion_promedio
FROM albumes al
INNER JOIN artistas ar ON al.id_artista = ar.id_artista
INNER JOIN canciones c ON al.id_album = c.id_album
GROUP BY al.id_album;
 
 -- 41. Obtener los artistas que no tienen ningun album registrado
SELECT ar.nombre AS artista
FROM artistas ar
LEFT JOIN albumes al ON ar.id_artista = al.id_artista
WHERE al.id_album IS NULL;
 
-- 42. Listar los usuarios que nunca han dado like a una cancion
SELECT u.nombre AS usuario
FROM usuarios u
LEFT JOIN likes l ON u.id_usuario = l.id_usuario
WHERE l.id_like IS NULL;
 
-- 43. Mostrar las canciones mas reproducidas por cada usuario (una por usuario)
WITH reproducciones_usuario AS (
    SELECT u.id_usuario, u.nombre, c.titulo, COUNT(h.id_historial) AS total
    FROM usuarios u
    JOIN historial_reproduccion h ON u.id_usuario = h.id_usuario
    JOIN canciones c ON h.id_cancion = c.id_cancion
    GROUP BY u.id_usuario, u.nombre, c.id_cancion, c.titulo
),
ranking AS (
    SELECT id_usuario, nombre, titulo, total,
           RANK() OVER (PARTITION BY id_usuario ORDER BY total DESC) AS rnk
    FROM reproducciones_usuario
)
SELECT id_usuario, nombre, titulo, total
FROM ranking
WHERE rnk = 1;
 
-- 44. Listar el top 5 de canciones mas agregadas a playlists
SELECT c.titulo AS cancion, COUNT(pc.id_playlist) AS total_playlists
FROM canciones c
INNER JOIN playlist_canciones pc ON c.id_cancion = pc.id_cancion
GROUP BY c.id_cancion
ORDER BY total_playlists DESC
LIMIT 5;
 
-- 45. Mostrar el plan con menor numero de usuarios suscritos
SELECT p.nombre AS plan, COUNT(s.id_usuario) AS total_usuarios
FROM planes p
LEFT JOIN suscripciones s ON p.id_plan = s.id_plan
GROUP BY p.id_plan
ORDER BY total_usuarios ASC
LIMIT 1;
 
-- 46. Listar las canciones reproducidas por usuarios de un pais especifico (ejemplo: Mexico)
SELECT DISTINCT c.titulo AS cancion, u.nombre AS usuario
FROM historial_reproduccion h
INNER JOIN usuarios u ON h.id_usuario = u.id_usuario
INNER JOIN canciones c ON h.id_cancion = c.id_cancion
WHERE u.pais = 'Mexico';
 
-- 47. Mostrar los artistas cuyo genero principal coincide con el genero mas popular en reproducciones
SELECT ar.nombre AS artista, ar.genero_principal
FROM artistas ar
WHERE ar.genero_principal = (
    SELECT al.genero
    FROM albumes al
    INNER JOIN canciones c ON al.id_album = c.id_album
    GROUP BY al.genero
    ORDER BY SUM(c.reproducciones) DESC
    LIMIT 1
);
 
-- 48. Listar los usuarios que tienen al menos una playlist con mas de 5 canciones
SELECT u.nombre AS usuario, pl.nombre AS playlist, COUNT(pc.id_cancion) AS total_canciones
FROM usuarios u
INNER JOIN playlists pl ON u.id_usuario = pl.id_usuario
INNER JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
GROUP BY pl.id_playlist
HAVING COUNT(pc.id_cancion) > 5;
 
-- 49. Mostrar los usuarios que comparten canciones en comun en sus playlists
SELECT DISTINCT u1.nombre AS usuario1, u2.nombre AS usuario2, c.titulo AS cancion
FROM playlist_canciones pc1
INNER JOIN playlists pl1 ON pc1.id_playlist = pl1.id_playlist
INNER JOIN usuarios u1 ON pl1.id_usuario = u1.id_usuario
INNER JOIN playlist_canciones pc2 ON pc1.id_cancion = pc2.id_cancion AND pc1.id_playlist <> pc2.id_playlist
INNER JOIN playlists pl2 ON pc2.id_playlist = pl2.id_playlist
INNER JOIN usuarios u2 ON pl2.id_usuario = u2.id_usuario
INNER JOIN canciones c ON pc1.id_cancion = c.id_cancion;
 
-- 50. Listar los artistas que tienen canciones en playlists de mas de 5 usuarios diferentes
SELECT ar.nombre AS artista, COUNT(DISTINCT pl.id_usuario) AS total_usuarios
FROM artistas ar
INNER JOIN albumes al ON ar.id_artista = al.id_artista
INNER JOIN canciones c ON al.id_album = c.id_album
INNER JOIN playlist_canciones pc ON c.id_cancion = pc.id_cancion
INNER JOIN playlists pl ON pc.id_playlist = pl.id_playlist
GROUP BY ar.id_artista
HAVING COUNT(DISTINCT pl.id_usuario) > 5;