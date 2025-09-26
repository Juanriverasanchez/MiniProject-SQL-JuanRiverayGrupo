-- ===========================================
-- CREATION SCRIPT FOR STREAMING MUSICAL DB
-- ===========================================

DROP DATABASE IF EXISTS streaming_musical;
CREATE DATABASE streaming_musical;
USE streaming_musical;

-- 1. Usuarios
CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    pais VARCHAR(50),
    fecha_registro DATE
);

-- 2. Planes
CREATE TABLE planes (
    id_plan INT AUTO_INCREMENT PRIMARY KEY,
    nombre_plan VARCHAR(50) NOT NULL,
    precio DECIMAL(6,2) NOT NULL,
    descripcion VARCHAR(200)
);

-- 3. Suscripciones
CREATE TABLE suscripciones (
    id_suscripcion INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    id_plan INT,
    fecha_inicio DATE,
    fecha_fin DATE,
    estado VARCHAR(20),
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_plan) REFERENCES planes(id_plan)
);

-- 4. Artistas
CREATE TABLE artistas (
    id_artista INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    pais VARCHAR(50),
    genero_principal VARCHAR(50)
);

-- 5. Álbumes
CREATE TABLE albumes (
    id_album INT AUTO_INCREMENT PRIMARY KEY,
    id_artista INT,
    titulo VARCHAR(100),
    fecha_lanzamiento DATE,
    genero VARCHAR(50),
    FOREIGN KEY (id_artista) REFERENCES artistas(id_artista)
);

-- 6. Canciones
CREATE TABLE canciones (
    id_cancion INT AUTO_INCREMENT PRIMARY KEY,
    id_album INT,
    titulo VARCHAR(100),
    duracion INT,
    reproducciones INT DEFAULT 0,
    FOREIGN KEY (id_album) REFERENCES albumes(id_album)
);

-- 7. Playlists
CREATE TABLE playlists (
    id_playlist INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    nombre VARCHAR(100),
    fecha_creacion DATE,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
);

-- 8. Playlist_Canciones (relación N:M)
CREATE TABLE playlist_canciones (
    id_playlist INT,
    id_cancion INT,
    PRIMARY KEY (id_playlist, id_cancion),
    FOREIGN KEY (id_playlist) REFERENCES playlists(id_playlist),
    FOREIGN KEY (id_cancion) REFERENCES canciones(id_cancion)
);

-- 9. Historial de Reproducción
CREATE TABLE historial_reproduccion (
    id_historial INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    id_cancion INT,
    fecha_reproduccion DATETIME,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_cancion) REFERENCES canciones(id_cancion)
);

-- 10. Likes
CREATE TABLE likes (
    id_like INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    id_cancion INT,
    fecha_like DATE,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_cancion) REFERENCES canciones(id_cancion)
);

-- ===========================================
-- INSERT DATA
-- ===========================================

-- Usuarios
INSERT INTO usuarios (nombre, email, pais, fecha_registro) VALUES
('Ana García', 'ana@email.com', 'España', '2023-01-15'),
('Luis Pérez', 'luis@email.com', 'México', '2023-02-20'),
('María López', 'maria@email.com', 'Argentina', '2023-03-10'),
('John Smith', 'john@email.com', 'USA', '2023-04-01'),
('Laura Fernández', 'laura@email.com', 'España', '2023-05-12'),
('Carlos Ruiz', 'carlos@email.com', 'Colombia', '2023-06-18'),
('Sofía Martínez', 'sofia@email.com', 'Chile', '2023-07-09'),
('Pedro Gómez', 'pedro@email.com', 'Perú', '2023-08-21'),
('Julia Santos', 'julia@email.com', 'Brasil', '2023-09-14'),
('David Torres', 'david@email.com', 'España', '2023-10-02'),
('Emma Wilson', 'emma@email.com', 'UK', '2023-10-11'),
('Andrés Rojas', 'andres@email.com', 'México', '2023-11-03'),
('Clara Méndez', 'clara@email.com', 'España', '2023-11-22'),
('Daniel Silva', 'daniel@email.com', 'Portugal', '2023-12-05'),
('Lucía Navarro', 'lucia@email.com', 'España', '2023-12-20');

-- Planes
INSERT INTO planes (nombre_plan, precio, descripcion) VALUES
('Free', 0.00, 'Plan gratuito con anuncios'),
('Premium Individual', 9.99, 'Plan sin anuncios, 1 usuario'),
('Premium Familiar', 14.99, 'Hasta 6 usuarios'),
('Estudiante', 4.99, 'Descuento para estudiantes');

-- Suscripciones
INSERT INTO suscripciones (id_usuario, id_plan, fecha_inicio, fecha_fin, estado) VALUES
(1, 2, '2023-01-15', '2024-01-15', 'Activa'),
(2, 3, '2023-02-20', '2024-02-20', 'Activa'),
(3, 1, '2023-03-10', NULL, 'Activa'),
(4, 2, '2023-04-01', '2024-04-01', 'Activa'),
(5, 4, '2023-05-12', '2024-05-12', 'Activa'),
(6, 2, '2023-06-18', '2024-06-18', 'Cancelada'),
(7, 3, '2023-07-09', '2024-07-09', 'Activa'),
(8, 2, '2023-08-21', '2024-08-21', 'Activa'),
(9, 3, '2023-09-14', '2024-09-14', 'Activa'),
(10, 1, '2023-10-02', NULL, 'Activa'),
(11, 2, '2023-10-11', '2024-10-11', 'Activa'),
(12, 4, '2023-11-03', '2024-11-03', 'Activa'),
(13, 2, '2023-11-22', '2024-11-22', 'Cancelada'),
(14, 3, '2023-12-05', '2024-12-05', 'Activa'),
(15, 2, '2023-12-20', '2024-12-20', 'Activa');

-- Artistas
INSERT INTO artistas (nombre, pais, genero_principal) VALUES
('Coldplay', 'UK', 'Rock'),
('Bad Bunny', 'Puerto Rico', 'Reggaeton'),
('Shakira', 'Colombia', 'Pop'),
('Adele', 'UK', 'Soul'),
('Drake', 'Canada', 'Hip Hop'),
('Dua Lipa', 'UK', 'Pop'),
('Maluma', 'Colombia', 'Reggaeton'),
('Taylor Swift', 'USA', 'Pop'),
('Ed Sheeran', 'UK', 'Pop'),
('Rosalía', 'España', 'Flamenco'),
('Imagine Dragons', 'USA', 'Rock'),
('Karol G', 'Colombia', 'Reggaeton'),
('Billie Eilish', 'USA', 'Pop'),
('Rauw Alejandro', 'Puerto Rico', 'Reggaeton'),
('Arctic Monkeys', 'UK', 'Rock');

-- Álbumes
INSERT INTO albumes (id_artista, titulo, fecha_lanzamiento, genero) VALUES
(1, 'Parachutes', '2000-07-10', 'Rock'),
(1, 'A Rush of Blood to the Head', '2002-08-26', 'Rock'),
(2, 'YHLQMDLG', '2020-02-29', 'Reggaeton'),
(2, 'Un Verano Sin Ti', '2022-05-06', 'Reggaeton'),
(3, 'Fijación Oral', '2005-06-03', 'Pop'),
(3, 'Sale el Sol', '2010-10-19', 'Pop'),
(4, '21', '2011-01-24', 'Soul'),
(5, 'Scorpion', '2018-06-29', 'Hip Hop'),
(6, 'Future Nostalgia', '2020-03-27', 'Pop'),
(7, 'Pretty Boy, Dirty Boy', '2015-10-30', 'Reggaeton'),
(8, '1989', '2014-10-27', 'Pop'),
(9, 'Divide', '2017-03-03', 'Pop'),
(10, 'Motomami', '2022-03-18', 'Flamenco'),
(11, 'Evolve', '2017-06-23', 'Rock'),
(12, 'KG0516', '2021-03-25', 'Reggaeton');

-- Canciones
INSERT INTO canciones (id_album, titulo, duracion, reproducciones) VALUES
(1, 'Yellow', 260, 1500),
(1, 'Trouble', 240, 1200),
(2, 'Clocks', 300, 2000),
(3, 'Safaera', 280, 2500),
(3, 'Yo Perreo Sola', 200, 1800),
(4, 'Me Porto Bonito', 220, 3000),
(5, 'La Tortura', 230, 2700),
(6, 'Loca', 210, 1900),
(7, 'Someone Like You', 285, 3200),
(8, 'God''s Plan', 210, 3500),
(9, 'Levitating', 200, 3100),
(10, 'Borró Cassette', 240, 1700),
(11, 'Shake It Off', 220, 2800),
(12, 'Shape of You', 240, 5000),
(13, 'Despechá', 180, 2200);

-- Playlists
INSERT INTO playlists (id_usuario, nombre, fecha_creacion) VALUES
(1, 'Favoritas Ana', '2023-02-01'),
(2, 'Reggaeton Hits', '2023-03-05'),
(3, 'Rock Classics', '2023-04-10'),
(4, 'Pop Mix', '2023-05-12'),
(5, 'Workout', '2023-06-20'),
(6, 'Relax', '2023-07-15'),
(7, 'Fiesta', '2023-08-25'),
(8, 'Viaje', '2023-09-01'),
(9, 'Estudio', '2023-09-20'),
(10, 'Top Songs', '2023-10-10'),
(11, 'Love Songs', '2023-10-25'),
(12, 'Indie Mix', '2023-11-11'),
(13, 'Dance Hits', '2023-11-28'),
(14, 'Reggaeton Mix', '2023-12-08'),
(15, 'Rock Power', '2023-12-18');

-- Playlist_Canciones
INSERT INTO playlist_canciones VALUES
(1,1),(1,2),(1,3),
(2,4),(2,5),(2,6),
(3,1),(3,11),(3,13),
(4,7),(4,9),(4,12),
(5,6),(5,8),(5,14),
(6,2),(6,10),(6,15),
(7,4),(7,5),(7,6),(7,14),
(8,9),(8,10),(8,11),
(9,12),(9,13),(9,15),
(10,7),(10,8),(10,14),
(11,1),(11,12),(11,13),
(12,9),(12,11),(12,15),
(13,4),(13,5),(13,10),
(14,6),(14,12),(14,14),
(15,1),(15,3),(15,13);

-- Historial de Reproducción
INSERT INTO historial_reproduccion (id_usuario, id_cancion, fecha_reproduccion) VALUES
(1,1,'2024-01-01 10:00:00'),
(1,3,'2024-01-01 12:00:00'),
(2,4,'2024-01-02 09:30:00'),
(2,6,'2024-01-03 14:15:00'),
(3,7,'2024-01-04 20:00:00'),
(3,8,'2024-01-05 21:00:00'),
(4,12,'2024-01-06 11:00:00'),
(4,13,'2024-01-07 17:00:00'),
(5,9,'2024-01-08 19:00:00'),
(6,5,'2024-01-09 15:00:00'),
(7,6,'2024-01-10 22:00:00'),
(8,10,'2024-01-11 16:30:00'),
(9,11,'2024-01-12 12:45:00'),
(10,12,'2024-01-13 18:10:00'),
(11,13,'2024-01-14 20:20:00');

-- Likes
INSERT INTO likes (id_usuario, id_cancion, fecha_like) VALUES
(1,1,'2024-01-01'),
(1,3,'2024-01-01'),
(2,4,'2024-01-02'),
(3,7,'2024-01-04'),
(4,12,'2024-01-06'),
(5,9,'2024-01-08'),
(6,5,'2024-01-09'),
(7,6,'2024-01-10'),
(8,10,'2024-01-11'),
(9,11,'2024-01-12'),
(10,12,'2024-01-13'),
(11,13,'2024-01-14'),
(12,9,'2024-01-15'),
(13,5,'2024-01-16'),
(14,6,'2024-01-17');

-- 1. Listar todas las canciones con el nombre de su álbum y artista.
SELECT c.titulo AS cancion, a.titulo AS album, ar.nombre AS artista
FROM canciones c
JOIN albumes a ON c.id_album = a.id_album
JOIN artistas ar ON a.id_artista = ar.id_artista;

-- 2. Mostrar usuarios y el plan al que están suscritos.
SELECT u.nombre, p.nombre_plan
FROM usuarios u
JOIN suscripciones s ON u.id_usuario = s.id_usuario
JOIN planes p ON s.id_plan = p.id_plan;

-- 3. Ver playlists de cada usuario junto con cuántas canciones contiene.
SELECT u.nombre, pl.nombre AS playlist, COUNT(pc.id_cancion) AS total_canciones
FROM playlists pl
JOIN usuarios u ON pl.id_usuario = u.id_usuario
LEFT JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
GROUP BY u.nombre, pl.nombre;

-- 4. Listar historial de reproducción con nombre de usuario y canción.
SELECT u.nombre, c.titulo AS cancion, h.fecha_reproduccion
FROM historial_reproduccion h
JOIN usuarios u ON h.id_usuario = u.id_usuario
JOIN canciones c ON h.id_cancion = c.id_cancion;

-- 5. Mostrar canciones y si tienen “likes”, junto con el usuario que dio like.
SELECT c.titulo AS cancion, u.nombre AS usuario
FROM canciones c
LEFT JOIN likes l ON c.id_cancion = l.id_cancion
LEFT JOIN usuarios u ON l.id_usuario = u.id_usuario;

-- 6. Usuarios que tienen más de 1 playlist.
SELECT u.nombre, COUNT(pl.id_playlist) AS total_playlists
FROM usuarios u
JOIN playlists pl ON u.id_usuario = pl.id_usuario
GROUP BY u.nombre
HAVING COUNT(pl.id_playlist) > 1;

-- 7. Canciones con más reproducciones que el promedio global.
SELECT titulo, reproducciones
FROM canciones
WHERE reproducciones > (SELECT AVG(reproducciones) FROM canciones);

-- 8. Artistas con al menos un álbum que tenga más de 3 canciones.
SELECT ar.nombre
FROM artistas ar
JOIN albumes al ON ar.id_artista = al.id_artista
JOIN canciones c ON al.id_album = c.id_album
GROUP BY ar.nombre, al.id_album
HAVING COUNT(c.id_cancion) > 1;

-- 9. Usuarios que dieron like a la canción más popular.
SELECT DISTINCT u.nombre
FROM usuarios u
JOIN likes l ON u.id_usuario = l.id_usuario
WHERE l.id_cancion = (
    SELECT id_cancion FROM canciones ORDER BY reproducciones DESC LIMIT 1
);

-- 10. Canciones reproducidas por más de 2 usuarios distintos.
SELECT c.titulo, COUNT(DISTINCT h.id_usuario) AS usuarios_distintos
FROM canciones c
JOIN historial_reproduccion h ON c.id_cancion = h.id_cancion
GROUP BY c.titulo
HAVING COUNT(DISTINCT h.id_usuario) > 2;

-- 11. Top 5 canciones más reproducidas.
SELECT titulo, reproducciones
FROM canciones
ORDER BY reproducciones DESC
LIMIT 5;

-- 12. Cantidad total de likes por artista.
SELECT ar.nombre AS artista, COUNT(l.id_like) AS total_likes
FROM artistas ar
JOIN albumes al ON ar.id_artista = al.id_artista
JOIN canciones c ON al.id_album = c.id_album
LEFT JOIN likes l ON c.id_cancion = l.id_cancion
GROUP BY ar.nombre;

-- 13. Promedio de duración de canciones por género.
SELECT al.genero, AVG(c.duracion) AS duracion_promedio
FROM canciones c
JOIN albumes al ON c.id_album = al.id_album
GROUP BY al.genero;

-- 14. Número de usuarios suscritos a cada plan.
SELECT p.nombre_plan, COUNT(s.id_usuario) AS total_usuarios
FROM planes p
LEFT JOIN suscripciones s ON p.id_plan = s.id_plan
GROUP BY p.nombre_plan;

-- 15. El usuario con más reproducciones en el historial.
SELECT u.nombre, COUNT(h.id_cancion) AS total_reproducciones
FROM usuarios u
JOIN historial_reproduccion h ON u.id_usuario = h.id_usuario
GROUP BY u.nombre
ORDER BY total_reproducciones DESC
LIMIT 1;

-- 16. Las 10 canciones más reproducidas.
SELECT titulo, reproducciones
FROM canciones
ORDER BY reproducciones DESC
LIMIT 10;

-- 17. Usuarios que tienen plan activo.
SELECT u.nombre
FROM usuarios u
JOIN suscripciones s ON u.id_usuario = s.id_usuario
WHERE s.estado = 'Activa';

-- 18. Listar las playlists con su cantidad respectiva de canciones.
SELECT pl.nombre AS playlist, COUNT(pc.id_cancion) AS total_canciones
FROM playlists pl
LEFT JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
GROUP BY pl.nombre;

-- 19. Listar las canciones reproducidas el último mes.
SELECT DISTINCT c.titulo
FROM historial_reproduccion h
JOIN canciones c ON h.id_cancion = c.id_cancion
WHERE h.fecha_reproduccion >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH);

-- 20. Usuarios que escucharon un mismo artista más de 2 veces.
SELECT u.nombre, ar.nombre AS artista, COUNT(*) AS veces
FROM historial_reproduccion h
JOIN canciones c ON h.id_cancion = c.id_cancion
JOIN albumes al ON c.id_album = al.id_album
JOIN artistas ar ON al.id_artista = ar.id_artista
JOIN usuarios u ON h.id_usuario = u.id_usuario
GROUP BY u.nombre, ar.nombre
HAVING COUNT(*) > 2;

-- 21. Canciones con duración mayor al promedio.
SELECT titulo, duracion
FROM canciones
WHERE duracion > (SELECT AVG(duracion) FROM canciones);

-- 22. Álbum con más reproducciones totales.
SELECT al.titulo, SUM(c.reproducciones) AS total_reproducciones
FROM albumes al
JOIN canciones c ON al.id_album = c.id_album
GROUP BY al.titulo
ORDER BY total_reproducciones DESC
LIMIT 1;

-- 23. Género musical más popular según reproducciones.
SELECT al.genero, SUM(c.reproducciones) AS total
FROM albumes al
JOIN canciones c ON al.id_album = c.id_album
GROUP BY al.genero
ORDER BY total DESC
LIMIT 1;

-- 24. Usuario con más likes dados.
SELECT u.nombre, COUNT(l.id_like) AS total_likes
FROM usuarios u
JOIN likes l ON u.id_usuario = l.id_usuario
GROUP BY u.nombre
ORDER BY total_likes DESC
LIMIT 1;

-- 25. Canciones que nunca han sido reproducidas.
SELECT c.titulo
FROM canciones c
LEFT JOIN historial_reproduccion h ON c.id_cancion = h.id_cancion
WHERE h.id_cancion IS NULL;

-- 26. Playlists con canciones de más de 2 géneros diferentes.
SELECT pl.nombre, COUNT(DISTINCT al.genero) AS generos
FROM playlists pl
JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
JOIN canciones c ON pc.id_cancion = c.id_cancion
JOIN albumes al ON c.id_album = al.id_album
GROUP BY pl.nombre
HAVING COUNT(DISTINCT al.genero) > 2;

-- 27. Usuarios que escucharon canciones de al menos 3 artistas distintos.
SELECT u.nombre, COUNT(DISTINCT ar.id_artista) AS artistas_distintos
FROM historial_reproduccion h
JOIN canciones c ON h.id_cancion = c.id_cancion
JOIN albumes al ON c.id_album = al.id_album
JOIN artistas ar ON al.id_artista = ar.id_artista
JOIN usuarios u ON h.id_usuario = u.id_usuario
GROUP BY u.nombre
HAVING COUNT(DISTINCT ar.id_artista) >= 3;

-- 28. Ranking de artistas por número de oyentes únicos.
SELECT ar.nombre, COUNT(DISTINCT h.id_usuario) AS oyentes_unicos
FROM artistas ar
JOIN albumes al ON ar.id_artista = al.id_artista
JOIN canciones c ON al.id_album = c.id_album
JOIN historial_reproduccion h ON c.id_cancion = h.id_cancion
GROUP BY ar.nombre
ORDER BY oyentes_unicos DESC;

-- 29. Plan con mayor ingreso generado (precio * suscriptores).
SELECT p.nombre_plan, p.precio * COUNT(s.id_usuario) AS ingreso
FROM planes p
JOIN suscripciones s ON p.id_plan = s.id_plan
WHERE s.estado = 'Activa'
GROUP BY p.nombre_plan, p.precio
ORDER BY ingreso DESC
LIMIT 1;

-- 30. Canciones agregadas a playlists en los últimos 7 días.
SELECT c.titulo, pl.nombre AS playlist
FROM playlist_canciones pc
JOIN canciones c ON pc.id_cancion = c.id_cancion
JOIN playlists pl ON pc.id_playlist = pl.id_playlist
WHERE pl.fecha_creacion >= DATE_SUB(CURDATE(), INTERVAL 7 DAY);

-- 31. Los 5 artistas con mayor cantidad de canciones.
SELECT ar.nombre, COUNT(c.id_cancion) AS total_canciones
FROM artistas ar
JOIN albumes al ON ar.id_artista = al.id_artista
JOIN canciones c ON al.id_album = c.id_album
GROUP BY ar.nombre
ORDER BY total_canciones DESC
LIMIT 5;

-- 32. Álbumes lanzados después de 2020.
SELECT al.titulo, ar.nombre
FROM albumes al
JOIN artistas ar ON al.id_artista = ar.id_artista
WHERE YEAR(al.fecha_lanzamiento) > 2020;

-- 33. Usuarios que nunca han creado una playlist.
SELECT u.nombre
FROM usuarios u
LEFT JOIN playlists pl ON u.id_usuario = pl.id_usuario
WHERE pl.id_usuario IS NULL;

-- 34. Canciones en más de 2 playlists distintas.
SELECT c.titulo, COUNT(DISTINCT pc.id_playlist) AS total_playlists
FROM canciones c
JOIN playlist_canciones pc ON c.id_cancion = pc.id_cancion
GROUP BY c.titulo
HAVING COUNT(DISTINCT pc.id_playlist) > 2;

-- 35. Artistas con canciones con más de 1000 reproducciones.
SELECT DISTINCT ar.nombre
FROM artistas ar
JOIN albumes al ON ar.id_artista = al.id_artista
JOIN canciones c ON al.id_album = c.id_album
WHERE c.reproducciones > 1000;

-- 36. Top 3 de usuarios con más canciones reproducidas.
SELECT u.nombre, COUNT(h.id_cancion) AS total
FROM usuarios u
JOIN historial_reproduccion h ON u.id_usuario = h.id_usuario
GROUP BY u.nombre
ORDER BY total DESC
LIMIT 3;

-- 37. Playlists con al menos una canción de cada género.
SELECT pl.nombre
FROM playlists pl
JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
JOIN canciones c ON pc.id_cancion = c.id_cancion
JOIN albumes al ON c.id_album = al.id_album
GROUP BY pl.nombre
HAVING COUNT(DISTINCT al.genero) = (SELECT COUNT(DISTINCT genero) FROM albumes);

-- 38. Usuarios con suscripción vencida.
SELECT u.nombre, s.fecha_fin
FROM usuarios u
JOIN suscripciones s ON u.id_usuario = s.id_usuario
WHERE s.fecha_fin < CURDATE();

-- 39. Canciones que recibieron likes de más de 3 usuarios.
SELECT c.titulo, COUNT(DISTINCT l.id_usuario) AS usuarios_distintos
FROM canciones c
JOIN likes l ON c.id_cancion = l.id_cancion
GROUP BY c.titulo
HAVING COUNT(DISTINCT l.id_usuario) > 3;

-- 40. Álbumes con la duración promedio de sus canciones.
SELECT al.titulo, AVG(c.duracion) AS promedio_duracion
FROM albumes al
JOIN canciones c ON al.id_album = c.id_album
GROUP BY al.titulo;

-- 41. Artistas que no tienen ningún álbum.
SELECT ar.nombre
FROM artistas ar
LEFT JOIN albumes al ON ar.id_artista = al.id_artista
WHERE al.id_artista IS NULL;

-- 42. Usuarios que nunca han dado like a una canción.
SELECT u.nombre
FROM usuarios u
LEFT JOIN likes l ON u.id_usuario = l.id_usuario
WHERE l.id_usuario IS NULL;

-- 43. Canción más reproducida por cada usuario.
SELECT u.nombre, c.titulo
FROM usuarios u
JOIN historial_reproduccion h ON u.id_usuario = h.id_usuario
JOIN canciones c ON h.id_cancion = c.id_cancion
WHERE h.id_cancion = (
    SELECT h2.id_cancion
    FROM historial_reproduccion h2
    WHERE h2.id_usuario = u.id_usuario
    GROUP BY h2.id_cancion
    ORDER BY COUNT(*) DESC
    LIMIT 1
);

-- 44. Top 5 canciones más agregadas a playlists.
SELECT c.titulo, COUNT(pc.id_playlist) AS veces
FROM canciones c
JOIN playlist_canciones pc ON c.id_cancion = pc.id_cancion
GROUP BY c.titulo
ORDER BY veces DESC
LIMIT 5;

-- 45. Plan con menor número de usuarios suscritos.
SELECT p.nombre_plan, COUNT(s.id_usuario) AS total
FROM planes p
LEFT JOIN suscripciones s ON p.id_plan = s.id_plan
GROUP BY p.nombre_plan
ORDER BY total ASC
LIMIT 1;

-- 46. Canciones reproducidas por usuarios de México.
SELECT DISTINCT c.titulo
FROM canciones c
JOIN historial_reproduccion h ON c.id_cancion = h.id_cancion
JOIN usuarios u ON h.id_usuario = u.id_usuario
WHERE u.pais = 'México';

-- 47. Artistas cuyo género coincide con el más popular.
SELECT DISTINCT ar.nombre
FROM artistas ar
WHERE ar.genero_principal = (
    SELECT al.genero
    FROM albumes al
    JOIN canciones c ON al.id_album = c.id_album
    GROUP BY al.genero
    ORDER BY SUM(c.reproducciones) DESC
    LIMIT 1
);

-- 48. Usuarios con al menos una playlist con más de 5 canciones.
SELECT DISTINCT u.nombre
FROM usuarios u
JOIN playlists pl ON u.id_usuario = pl.id_usuario
JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
GROUP BY u.nombre, pl.id_playlist
HAVING COUNT(pc.id_cancion) > 5;

-- 49. Usuarios que comparten canciones en común en sus playlists.
SELECT DISTINCT u1.nombre AS usuario1, u2.nombre AS usuario2
FROM playlist_canciones pc1
JOIN playlists pl1 ON pc1.id_playlist = pl1.id_playlist
JOIN usuarios u1 ON pl1.id_usuario = u1.id_usuario
JOIN playlist_canciones pc2 ON pc1.id_cancion = pc2.id_cancion
JOIN playlists pl2 ON pc2.id_playlist = pl2.id_playlist
JOIN usuarios u2 ON pl2.id_usuario = u2.id_usuario
WHERE u1.id_usuario < u2.id_usuario;

-- 50. Artistas con canciones en playlists de más de 5 usuarios.
SELECT ar.nombre, COUNT(DISTINCT pl.id_usuario) AS usuarios_distintos
FROM artistas ar
JOIN albumes al ON ar.id_artista = al.id_artista
JOIN canciones c ON al.id_album = c.id_album
JOIN playlist_canciones pc ON c.id_cancion = pc.id_cancion
JOIN playlists pl ON pc.id_playlist = pl.id_playlist
GROUP BY ar.nombre
HAVING COUNT(DISTINCT pl.id_usuario) > 3;
