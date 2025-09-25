-- 1. Crear base de datos
CREATE DATABASE streaming_musical;
USE streaming_musical;
 
-- 2. Crear 10 tablas
 
-- Usuarios
CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    pais VARCHAR(50),
    fecha_registro DATE
    );
-- Planes
CREATE TABLE planes (
    id_plan INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    precio DECIMAL(6,2),
    descripcion TEXT
    );
 
-- Suscripciones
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
-- Artistas
CREATE TABLE artistas (
    id_artista INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    pais VARCHAR(50),
    genero_principal VARCHAR(50)
);    
 
-- Albumes
CREATE TABLE albumes (
    id_album INT AUTO_INCREMENT PRIMARY KEY,
    id_artista INT,
    titulo VARCHAR(100),
    fecha_lanzamiento DATE,
    genero VARCHAR(50),
    FOREIGN KEY (id_artista) REFERENCES artistas(id_artista)
);
 
-- Canciones
CREATE TABLE canciones (
    id_cancion INT AUTO_INCREMENT PRIMARY KEY,
    id_album INT,
    titulo VARCHAR(100),
    duracion TIME,
    reproducciones INT DEFAULT 0,
    FOREIGN KEY (id_album) REFERENCES albumes(id_album)
);
 
-- Playlists
CREATE TABLE playlists (
    id_playlist INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    nombre VARCHAR(100),
    fecha_creacion DATE,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
    );
-- Tabla de intersección canciones-playlists (N:N)
CREATE TABLE playlist_canciones (
    id_playlist INT,
    id_cancion INT,
    PRIMARY KEY (id_playlist, id_cancion),
    FOREIGN KEY (id_playlist) REFERENCES playlists(id_playlist),
    FOREIGN KEY (id_cancion) REFERENCES canciones(id_cancion)
);    
 
-- Historial de reproducción
CREATE TABLE historial_reproduccion (
    id_historial INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    id_cancion INT,
    fecha_reproduccion DATETIME,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_cancion) REFERENCES canciones(id_cancion)
);
 
-- Likes
CREATE TABLE likes (
    id_like INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    id_cancion INT,
    fecha_like DATE,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_cancion) REFERENCES canciones(id_cancion)
);

-- 3. Insertar 15 registros por tabla
 
-- Usuarios
INSERT INTO usuarios (nombre, email, pais, fecha_registro) VALUES
('Ana Lopez','ana@example.com','España','2023-01-10'),
('Carlos Perez','carlos@example.com','Mexico','2023-02-14'),
('Lucia Fernandez','lucia@example.com','Argentina','2023-03-01'),
('Pedro Martinez','pedro@example.com','Chile','2023-04-20'),
('Marta Garcia','marta@example.com','Colombia','2023-05-12'),
('Sofia Torres','sofia@example.com','Peru','2023-06-25'),
('Diego Ramirez','diego@example.com','España','2023-07-30'),
('Valeria Suarez','valeria@example.com','Mexico','2023-08-15'),
('Andres Gutierrez','andres@example.com','Argentina','2023-09-05'),
('Claudia Mendez','claudia@example.com','Chile','2023-10-10'),
('Raul Castro','raul@example.com','Colombia','2023-11-18'),
('Elena Vargas','elena@example.com','Peru','2023-12-22'),
('Tomas Herrera','tomas@example.com','España','2024-01-02'),
('Camila Morales','camila@example.com','Mexico','2024-02-14'),
('Javier Dominguez','javier@example.com','Argentina','2024-03-03');
 
-- Planes
INSERT INTO planes (nombre, precio, descripcion) VALUES
('Gratis', 0.00, 'Acceso limitado con anuncios'),
('Estudiante', 4.99, 'Plan con descuento para estudiantes'),
('Individual', 9.99, 'Plan estandar sin anuncios'),
('Duo', 12.99, 'Dos cuentas con descuento'),
('Familiar', 14.99, 'Hasta 6 cuentas familiares'),
('Premium Plus', 19.99, 'Audio HiFi y descargas ilimitadas'),
('Anual Basico', 99.99, 'Plan anual con ahorro'),
('Anual Premium', 149.99, 'Plan anual premium con beneficios extra'),
('Corporativo', 29.99, 'Para oficinas pequeñas'),
('VIP', 49.99, 'Acceso exclusivo y conciertos en vivo'),
('Promo Verano', 7.99, 'Oferta limitada'),
('Promo Invierno', 6.99, 'Oferta especial'),
('Regional', 3.99, 'Plan adaptado a precios locales'),
('Lite', 5.99, 'Acceso movil limitado'),
('Super Premium', 59.99, 'Experiencia maxima');
 
-- Artistas
INSERT INTO artistas (nombre, pais, genero_principal) VALUES
('Shakira','Colombia','Pop'),
('Bad Bunny','Puerto Rico','Regueton'),
('Coldplay','Reino Unido','Rock'),
('Taylor Swift','EEUU','Pop'),
('Dua Lipa','Reino Unido','Pop'),
('BTS','Corea del Sur','K-pop'),
('J Balvin','Colombia','Regueton'),
('Ed Sheeran','Reino Unido','Pop'),
('Rosalia','España','Flamenco Urbano'),
('The Weeknd','Canada','R&B'),
('Maluma','Colombia','Regueton'),
('Imagine Dragons','EEUU','Rock'),
('Karol G','Colombia','Regueton'),
('Adele','Reino Unido','Soul'),
('Drake','Canada','Hip-Hop');
 
-- Albumes
INSERT INTO albumes (id_artista, titulo, fecha_lanzamiento, genero) VALUES
(1,'Laundry Service','2001-11-13','Pop'),
(2,'Un Verano Sin Ti','2022-05-06','Regueton'),
(3,'Parachutes','2000-07-10','Rock'),
(4,'1989','2014-10-27','Pop'),
(5,'Future Nostalgia','2020-03-27','Pop'),
(6,'Map of the Soul','2019-04-12','K-pop'),
(7,'Colores','2020-03-19','Regueton'),
(8,'Divide','2017-03-03','Pop'),
(9,'Motomami','2022-03-18','Flamenco Urbano'),
(10,'After Hours','2020-03-20','R&B'),
(11,'Papi Juancho','2020-08-21','Regueton'),
(12,'Night Visions','2012-09-04','Rock'),
(13,'Manana Sera Bonito','2023-02-24','Regueton'),
(14,'25','2015-11-20','Soul'),
(15,'Scorpion','2018-06-29','Hip-Hop');
 
-- Canciones
INSERT INTO canciones (id_album, titulo, duracion, reproducciones) VALUES
(1,'Whenever Wherever','00:03:16',5000000),
(2,'Titi Me Pregunto','00:04:03',8000000),
(3,'Yellow','00:04:29',7000000),
(4,'Blank Space','00:03:52',9000000),
(5,'Levitating','00:03:24',10000000),
(6,'Boy With Luv','00:03:49',6000000),
(7,'Azul','00:03:05',3000000),
(8,'Shape of You','00:03:53',15000000),
(9,'Saoko','00:02:17',4000000),
(10,'Blinding Lights','00:03:20',20000000),
(11,'Hawai','00:03:21',5000000),
(12,'Radioactive','00:03:07',10000000),
(13,'Provenza','00:03:30',7000000),
(14,'Hello','00:04:55',12000000),
(15,'Gods Plan','00:03:19',15000000);
 
-- Playlists
INSERT INTO playlists (id_usuario, nombre, fecha_creacion) VALUES
(1,'Pop Hits','2023-02-01'),
(2,'Regueton del Momento','2023-03-01'),
(3,'Rock Classics','2023-04-01'),
(4,'K-pop Vibes','2023-05-01'),
(5,'Workout','2023-06-01'),
(6,'Relax','2023-07-01'),
(7,'Fiesta Latina','2023-08-01'),
(8,'Indie','2023-09-01'),
(9,'Romanticas','2023-10-01'),
(10,'R&B Essentials','2023-11-01'),
(11,'Viaje en Carro','2023-12-01'),
(12,'Focus','2024-01-01'),
(13,'Musica 2000s','2024-02-01'),
(14,'Top Mundial','2024-03-01'),
(15,'Favoritas','2024-04-01');
 
-- Canciones en playlists (N:N)
INSERT INTO playlist_canciones VALUES
(1,1),(1,4),(1,5),
(2,2),(2,7),(2,11),
(3,3),(3,12),
(4,6),
(5,8),(5,10),
(6,9),(6,14),
(7,2),(7,13),(7,11),
(8,3),(8,9),
(9,14),(9,1),
(10,10),(10,15),
(11,8),(11,12),
(12,5),(12,15),
(13,1),(13,3),(13,14),
(14,2),(14,5),(14,8),(14,10),
(15,4),(15,13),(15,15);
 
-- Suscripciones
INSERT INTO suscripciones (id_usuario, id_plan, fecha_inicio, fecha_fin, estado) VALUES
(1,3,'2023-01-10','2024-01-10','Activa'),
(2,2,'2023-02-14','2024-02-14','Activa'),
(3,1,'2023-03-01','2024-03-01','Expirada'),
(4,5,'2023-04-20','2024-04-20','Activa'),
(5,4,'2023-05-12','2024-05-12','Activa'),
(6,6,'2023-06-25','2024-06-25','Activa'),
(7,3,'2023-07-30','2024-07-30','Activa'),
(8,2,'2023-08-15','2024-08-15','Activa'),
(9,1,'2023-09-05','2024-09-05','Expirada'),
(10,5,'2023-10-10','2024-10-10','Activa'),
(11,4,'2023-11-18','2024-11-18','Activa'),
(12,6,'2023-12-22','2024-12-22','Activa'),
(13,3,'2024-01-02','2025-01-02','Activa'),
(14,2,'2024-02-14','2025-02-14','Activa'),
(15,5,'2024-03-03','2025-03-03','Activa');
 
-- Historial de reproduccion
INSERT INTO historial_reproduccion (id_usuario, id_cancion, fecha_reproduccion) VALUES
(1,1,'2024-01-01 12:00:00'),
(1,5,'2024-01-01 13:00:00'),
(2,2,'2024-01-02 10:00:00'),
(2,7,'2024-01-02 11:00:00'),
(3,3,'2024-01-03 15:00:00'),
(3,12,'2024-01-03 16:00:00'),
(4,6,'2024-01-04 09:30:00'),
(5,8,'2024-01-05 18:00:00'),
(6,9,'2024-01-06 22:00:00'),
(7,2,'2024-01-07 14:00:00'),
(8,3,'2024-01-08 17:00:00'),
(9,14,'2024-01-09 20:00:00'),
(10,10,'2024-01-10 12:30:00'),
(11,11,'2024-01-11 19:00:00'),
(12,15,'2024-01-12 21:00:00');
 
-- Likes
INSERT INTO likes (id_usuario, id_cancion, fecha_like) VALUES
(1,1,'2024-01-01'),
(2,2,'2024-01-02'),
(3,3,'2024-01-03'),
(4,4,'2024-01-04'),
(5,5,'2024-01-05'),
(6,6,'2024-01-06'),
(7,7,'2024-01-07'),
(8,8,'2024-01-08'),
(9,9,'2024-01-09'),
(10,10,'2024-01-10'),
(11,11,'2024-01-11'),
(12,12,'2024-01-12'),
(13,13,'2024-01-13'),
(14,14,'2024-01-14'),
(15,15,'2024-01-15');
