-- CREACIÓN DE BASE DE DATOS
CREATE DATABASE streaming_clasico;
USE streaming_clasico;

-- TABLA USUARIOS
CREATE TABLE usuarios (
    usr_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_usr VARCHAR(100) NOT NULL,
    correo_usr VARCHAR(120) UNIQUE NOT NULL,
    pais_usr VARCHAR(80),
    fecha_registro DATE DEFAULT (CURRENT_DATE),
    nivel_experiencia ENUM('Aficionado','Estudiante','Músico','Director') DEFAULT 'Aficionado'
);

-- TABLA PLANES
CREATE TABLE planes (
    pln_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_plan VARCHAR(50) NOT NULL,
    precio DECIMAL(6,2) NOT NULL,
    descripcion TEXT,
    duracion_meses INT DEFAULT 1 CHECK(duracion_meses > 0)
);

-- TABLA SUSCRIPCIONES
CREATE TABLE suscripciones (
    susc_id INT AUTO_INCREMENT PRIMARY KEY,
    usr_id INT NOT NULL,
    pln_id INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE,
    estado ENUM('Activa','Vencida','Cancelada') DEFAULT 'Activa',
    FOREIGN KEY (usr_id) REFERENCES usuarios(usr_id) ON DELETE CASCADE,
    FOREIGN KEY (pln_id) REFERENCES planes(pln_id) ON DELETE CASCADE
);

-- TABLA ARTISTAS (compositores, directores, orquestas)
CREATE TABLE artistas (
    art_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_artista VARCHAR(120) NOT NULL,
    tipo_artista ENUM('Compositor','Director','Orquesta','Solista') NOT NULL,
    pais_origen VARCHAR(80),
    periodo_musical ENUM('Barroco','Clásico','Romántico','Contemporáneo','Ópera','Sinfónica'),
    popularidad INT DEFAULT 0 CHECK(popularidad >= 0)
);

-- TABLA ÁLBUMES (grabaciones o colecciones)
CREATE TABLE albumes (
    alb_id INT AUTO_INCREMENT PRIMARY KEY,
    art_id INT NOT NULL,
    titulo_album VARCHAR(150) NOT NULL,
    fecha_lanzamiento DATE,
    periodo_musical ENUM('Barroco','Clásico','Romántico','Contemporáneo','Ópera','Sinfónica'),
    FOREIGN KEY (art_id) REFERENCES artistas(art_id) ON DELETE CASCADE
);

-- TABLA PIEZAS (obras en lugar de “canciones”)
CREATE TABLE piezas (
    pie_id INT AUTO_INCREMENT PRIMARY KEY,
    alb_id INT NOT NULL,
    titulo_pieza VARCHAR(150) NOT NULL,
    duracion_segundos INT CHECK(duracion_segundos > 0),
    reproducciones INT DEFAULT 0,
    FOREIGN KEY (alb_id) REFERENCES albumes(alb_id) ON DELETE CASCADE
);

-- TABLA PLAYLISTS
CREATE TABLE playlists (
    ply_id INT AUTO_INCREMENT PRIMARY KEY,
    usr_id INT NOT NULL,
    nombre_playlist VARCHAR(120) NOT NULL,
    fecha_creacion DATE DEFAULT (CURRENT_DATE),
    mood_playlist ENUM('Relax','Estudio','Inspiración','Ópera Nocturna','Virtuosismo') DEFAULT 'Relax',
    FOREIGN KEY (usr_id) REFERENCES usuarios(usr_id) ON DELETE CASCADE
);

-- TABLA PLAYLIST_PIEZAS (relación N:M entre playlists y piezas)
CREATE TABLE playlist_piezas (
    plyp_id INT AUTO_INCREMENT PRIMARY KEY,
    ply_id INT NOT NULL,
    pie_id INT NOT NULL,
    fecha_agregado DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (ply_id) REFERENCES playlists(ply_id) ON DELETE CASCADE,
    FOREIGN KEY (pie_id) REFERENCES piezas(pie_id) ON DELETE CASCADE
);

-- TABLA HISTORIAL DE REPRODUCCIÓN
CREATE TABLE historial_reproduccion (
    hist_id INT AUTO_INCREMENT PRIMARY KEY,
    usr_id INT NOT NULL,
    pie_id INT NOT NULL,
    fecha_reproduccion DATETIME DEFAULT CURRENT_TIMESTAMP,
    dispositivo VARCHAR(50) DEFAULT 'Desconocido',
    FOREIGN KEY (usr_id) REFERENCES usuarios(usr_id) ON DELETE CASCADE,
    FOREIGN KEY (pie_id) REFERENCES piezas(pie_id) ON DELETE CASCADE
);

-- TABLA LIKES
CREATE TABLE likes (
    like_id INT AUTO_INCREMENT PRIMARY KEY,
    usr_id INT NOT NULL,
    pie_id INT NOT NULL,
    fecha_like DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (usr_id) REFERENCES usuarios(usr_id) ON DELETE CASCADE,
    FOREIGN KEY (pie_id) REFERENCES piezas(pie_id) ON DELETE CASCADE,
    UNIQUE (usr_id, pie_id)
);

USE streaming_clasico;

-- ========================================
-- USUARIOS (15 registros)
-- ========================================
INSERT INTO usuarios (usr_id, nombre_usr, correo_usr, pais_usr, fecha_registro, nivel_experiencia) VALUES
(1,'Ana Martínez','ana.martinez@example.com','España','2025-01-10','Aficionado'),
(2,'Carlos Gómez','carlos.gomez@example.com','México','2025-02-15','Estudiante'),
(3,'María López','maria.lopez@example.com','Argentina','2025-03-01','Músico'),
(4,'Luis Fernández','luis.fernandez@example.com','Chile','2025-03-20','Aficionado'),
(5,'Elena Rossi','elena.rossi@example.com','Italia','2025-04-05','Director'),
(6,'Sofía Hernández','sofiah@example.com','España','2025-04-15','Estudiante'),
(7,'Mateo Ramírez','mateor@example.com','México','2025-04-18','Aficionado'),
(8,'Valentina Torres','valentt@example.com','Colombia','2025-04-20','Músico'),
(9,'Diego Silva','diegos@example.com','Chile','2025-05-01','Estudiante'),
(10,'Camila Duarte','camid@example.com','Brasil','2025-05-05','Aficionado'),
(11,'Andrés Pérez','andresp@example.com','Argentina','2025-05-08','Músico'),
(12,'Lucía García','lucig@example.com','España','2025-05-10','Aficionado'),
(13,'Javier Cruz','jcruz@example.com','México','2025-05-12','Director'),
(14,'Paula Medina','paulam@example.com','España','2025-05-15','Estudiante'),
(15,'Ricardo López','ricardol@example.com','Perú','2025-05-20','Músico');

-- ========================================
-- PLANES (15 registros)
-- ========================================
INSERT INTO planes (pln_id, nombre_plan, precio, descripcion, duracion_meses) VALUES
(1,'Plan Estudiante',4.99,'Acceso básico para estudiantes',1),
(2,'Plan Premium',14.99,'Acceso completo sin anuncios',1),
(3,'Plan Familiar',19.99,'Hasta 5 usuarios',1),
(4,'Plan Ópera',9.99,'Acceso a grabaciones de óperas',1),
(5,'Plan Barroco',7.99,'Acceso especializado en música barroca',1),
(6,'Plan Clásico',8.99,'Acceso especializado en periodo clásico',1),
(7,'Plan Romántico',8.99,'Acceso especializado en periodo romántico',1),
(8,'Plan Contemporáneo',6.99,'Obras modernas y actuales',1),
(9,'Plan Orquestal',12.99,'Grabaciones de orquestas sinfónicas',1),
(10,'Plan Coleccionista',24.99,'Grabaciones históricas exclusivas',3),
(11,'Plan Director',29.99,'Ediciones con partituras para directores',6),
(12,'Plan Solista',5.99,'Acceso a obras de cámara y recitales',1),
(13,'Plan Educativo',3.99,'Especial para estudiantes de música',1),
(14,'Plan VIP',49.99,'Acceso ilimitado y meet & greet digital',12),
(15,'Plan Streaming HD',15.99,'Streaming en alta calidad',1);

-- ========================================
-- SUSCRIPCIONES (15 registros)
-- ========================================
INSERT INTO suscripciones (susc_id, usr_id, pln_id, fecha_inicio, fecha_fin, estado) VALUES
(1,1,2,'2025-01-10','2025-02-10','Vencida'),
(2,2,1,'2025-02-15','2025-03-15','Vencida'),
(3,3,2,'2025-03-01','2025-04-01','Activa'),
(4,4,1,'2025-03-20','2025-04-20','Activa'),
(5,5,3,'2025-04-05','2025-05-05','Activa'),
(6,6,4,'2025-04-15','2025-05-15','Activa'),
(7,7,5,'2025-04-18','2025-05-18','Activa'),
(8,8,6,'2025-04-20','2025-05-20','Activa'),
(9,9,7,'2025-05-01','2025-06-01','Activa'),
(10,10,8,'2025-05-05','2025-06-05','Activa'),
(11,11,9,'2025-05-08','2025-06-08','Activa'),
(12,12,10,'2025-05-10','2025-08-10','Activa'),
(13,13,11,'2025-05-12','2025-11-12','Activa'),
(14,14,12,'2025-05-15','2025-06-15','Activa'),
(15,15,13,'2025-05-20','2025-06-20','Activa');

-- ========================================
-- ARTISTAS (15 registros)
-- ========================================
INSERT INTO artistas (art_id, nombre_artista, tipo_artista, pais_origen, periodo_musical, popularidad) VALUES
(1,'Ludwig van Beethoven','Compositor','Alemania','Romántico',95),
(2,'Wolfgang Amadeus Mozart','Compositor','Austria','Clásico',100),
(3,'Johann Sebastian Bach','Compositor','Alemania','Barroco',90),
(4,'Herbert von Karajan','Director','Austria','Sinfónica',85),
(5,'Berliner Philharmoniker','Orquesta','Alemania','Sinfónica',80),
(6,'Antonio Vivaldi','Compositor','Italia','Barroco',85),
(7,'Gustav Mahler','Compositor','Austria','Romántico',88),
(8,'Claudio Abbado','Director','Italia','Sinfónica',80),
(9,'London Symphony Orchestra','Orquesta','Reino Unido','Sinfónica',75),
(10,'Frédéric Chopin','Compositor','Polonia','Romántico',92),
(11,'Igor Stravinsky','Compositor','Rusia','Contemporáneo',85),
(12,'Pyotr Ilyich Tchaikovsky','Compositor','Rusia','Romántico',97),
(13,'Philharmonia Orchestra','Orquesta','Reino Unido','Sinfónica',78),
(14,'Riccardo Muti','Director','Italia','Sinfónica',82),
(15,'Martha Argerich','Solista','Argentina','Romántico',95);

-- ========================================
-- ÁLBUMES (15 registros)
-- ========================================
INSERT INTO albumes (alb_id, art_id, titulo_album, fecha_lanzamiento, periodo_musical) VALUES
(1,1,'Sinfonías completas','2020-01-01','Romántico'),
(2,2,'Conciertos para piano','2018-05-01','Clásico'),
(3,3,'El arte de la fuga','2019-03-15','Barroco'),
(4,4,'Dirección de sinfonías','2021-07-01','Sinfónica'),
(5,5,'Concierto en vivo Berlín','2022-09-20','Sinfónica'),
(6,6,'Las cuatro estaciones','2017-04-01','Barroco'),
(7,7,'Sinfonías completas Mahler','2021-11-15','Romántico'),
(8,8,'Conciertos dirigidos por Abbado','2020-09-10','Sinfónica'),
(9,9,'Grandes éxitos LSO','2018-06-20','Sinfónica'),
(10,10,'Nocturnos y Baladas','2019-08-30','Romántico'),
(11,11,'La consagración de la primavera','2022-02-15','Contemporáneo'),
(12,12,'El lago de los cisnes','2016-12-01','Romántico'),
(13,13,'Grandes sinfonías Philharmonia','2020-05-05','Sinfónica'),
(14,14,'Dirección sinfónica Muti','2021-03-25','Sinfónica'),
(15,15,'Recital de piano en vivo','2022-07-12','Romántico');

-- ========================================
-- PIEZAS (15 registros)
-- ========================================
INSERT INTO piezas (pie_id, alb_id, titulo_pieza, duracion_segundos, reproducciones) VALUES
(1,1,'Sinfonía n.º 5 en do menor, Op.67: I. Allegro con brio',425,1200),
(2,1,'Sinfonía n.º 9 en re menor, Op.125: IV. Coral',1500,2000),
(3,2,'Concierto para piano n.º 21 en do mayor, K.467: Andante',420,950),
(4,3,'Tocata y fuga en re menor, BWV 565',540,1800),
(5,3,'El arte de la fuga: Contrapunctus I',360,600),
(6,4,'Requiem: Lacrimosa (Mozart, dir. Karajan)',480,1100),
(7,5,'Concierto en vivo Berlín: Obertura Leonore III',600,750),
(8,6,'Las cuatro estaciones: Primavera I',600,1300),
(9,6,'Las cuatro estaciones: Invierno III',580,900),
(10,7,'Sinfonía n.º 2 Mahler: I Allegro maestoso',1200,1100),
(11,7,'Sinfonía n.º 5 Mahler: Adagietto',600,1400),
(12,10,'Nocturno Op.9 n.º2',300,1700),
(13,11,'La consagración de la primavera: Parte I',950,850),
(14,12,'El lago de los cisnes: Acto II',720,1600),
(15,9,'Obertura 1812 - LSO',800,1800);

-- ========================================
-- PLAYLISTS (15 registros)
-- ========================================
INSERT INTO playlists (ply_id, usr_id, nombre_playlist, fecha_creacion, mood_playlist) VALUES
(1,1,'Clásicos para estudiar','2025-01-15','Estudio'),
(2,2,'Ópera Nocturna','2025-02-20','Ópera Nocturna'),
(3,3,'Virtuosismo Pianístico','2025-03-05','Virtuosismo'),
(4,4,'Barroco Inspirador','2025-03-22','Inspiración'),
(5,5,'Relax Sinfónico','2025-04-07','Relax'),
(6,6,'Chopin Relax','2025-04-15','Relax'),
(7,7,'Mahler Sinfonías','2025-05-01','Inspiración'),
(8,8,'Barroco Vivaldi','2025-05-10','Estudio'),
(9,9,'Contemporáneo Stravinsky','2025-05-15','Virtuosismo'),
(10,10,'Románticos al piano','2025-05-20','Relax'),
(11,11,'Óperas inmortales','2025-06-01','Ópera Nocturna'),
(12,12,'Tchaikovsky Hits','2025-06-10','Inspiración'),
(13,13,'Sinfónicas modernas','2025-06-15','Relax'),
(14,14,'Directores legendarios','2025-07-01','Virtuosismo'),
(15,15,'Piano virtuoso','2025-07-10','Virtuosismo');

-- ========================================
-- PLAYLIST_PIEZAS (15 registros)
-- ========================================
INSERT INTO playlist_piezas (plyp_id, ply_id, pie_id, fecha_agregado) VALUES
(1,1,1,'2025-01-15'),
(2,1,3,'2025-01-15'),
(3,2,6,'2025-02-20'),
(4,3,3,'2025-03-05'),
(5,3,2,'2025-03-05'),
(6,4,4,'2025-03-22'),
(7,5,7,'2025-04-07'),
(8,6,12,'2025-04-15'),
(9,7,10,'2025-05-01'),
(10,8,8,'2025-05-10'),
(11,9,13,'2025-05-15'),
(12,10,12,'2025-05-20'),
(13,11,6,'2025-06-01'),
(14,12,14,'2025-06-10'),
(15,13,15,'2025-06-15');

-- ========================================
-- HISTORIAL (15 registros)
-- ========================================
INSERT INTO historial_reproduccion (hist_id, usr_id, pie_id, fecha_reproduccion, dispositivo) VALUES
(1,1,1,'2025-09-24 21:45:00','Móvil'),
(2,2,3,'2025-09-24 20:10:00','Ordenador'),
(3,3,4,'2025-09-23 19:05:00','Tablet'),
(4,1,2,'2025-09-22 18:00:00','Ordenador'),
(5,5,6,'2025-09-21 22:15:00','Móvil'),
(6,6,12,'2025-04-15 20:00:00','Móvil'),
(7,7,10,'2025-05-01 21:00:00','Ordenador'),
(8,8,8,'2025-05-10 19:30:00','Tablet'),
(9,9,13,'2025-05-15 18:20:00','Móvil'),
(10,10,12,'2025-05-20 22:00:00','Ordenador'),
(11,11,6,'2025-06-01 20:15:00','Tablet'),
(12,12,14,'2025-06-10 21:45:00','Móvil'),
(13,13,15,'2025-06-15 23:10:00','Ordenador'),
(14,14,11,'2025-07-01 20:40:00','Móvil'),
(15,15,15,'2025-07-10 19:55:00','Tablet');

-- ========================================
-- LIKES (15 registros)
-- ========================================
INSERT INTO likes (like_id, usr_id, pie_id, fecha_like) VALUES
(1,1,1,'2025-01-16'),
(2,2,3,'2025-02-22'),
(3,3,4,'2025-03-06'),
(4,4,5,'2025-03-23'),
(5,5,2,'2025-04-08'),
(6,6,12,'2025-04-16'),
(7,7,10,'2025-05-02'),
(8,8,8,'2025-05-11'),
(9,9,13,'2025-05-16'),
(10,10,12,'2025-05-21'),
(11,11,6,'2025-06-02'),
(12,12,14,'2025-06-11'),
(13,13,15,'2025-06-16'),
(14,14,11,'2025-07-02'),
(15,15,15,'2025-07-11');

-- 1. Listar todas las canciones (piezas) con el nombre de su álbum y artista.
SELECT p.titulo_pieza, a.titulo_album, ar.nombre_artista
FROM piezas p
JOIN albumes a ON p.alb_id = a.alb_id
JOIN artistas ar ON a.art_id = ar.art_id;

-- 2. Mostrar usuarios y el plan al que están suscritos.
SELECT u.nombre_usr, pl.nombre_plan, s.estado
FROM usuarios u
JOIN suscripciones s ON u.usr_id = s.usr_id
JOIN planes pl ON s.pln_id = pl.pln_id;

-- 3. Ver playlists de cada usuario junto con cuántas canciones contiene.
SELECT u.nombre_usr, pl.nombre_playlist, COUNT(pp.pie_id) AS total_piezas
FROM playlists pl
JOIN usuarios u ON pl.usr_id = u.usr_id
LEFT JOIN playlist_piezas pp ON pl.ply_id = pp.ply_id
GROUP BY u.nombre_usr, pl.nombre_playlist;

-- 4. Listar historial de reproducción con nombre de usuario y canción (pieza).
SELECT u.nombre_usr, p.titulo_pieza, h.fecha_reproduccion, h.dispositivo
FROM historial_reproduccion h
JOIN usuarios u ON h.usr_id = u.usr_id
JOIN piezas p ON h.pie_id = p.pie_id
ORDER BY h.fecha_reproduccion DESC;

-- 5. Mostrar canciones (piezas) y si tienen “likes”, junto con el usuario que dio like.
SELECT p.titulo_pieza, u.nombre_usr AS dio_like
FROM piezas p
LEFT JOIN likes l ON p.pie_id = l.pie_id
LEFT JOIN usuarios u ON l.usr_id = u.usr_id
ORDER BY p.titulo_pieza;

-- 6. Usuarios que tienen más de 1 playlist.
SELECT u.nombre_usr, COUNT(pl.ply_id) AS num_playlists
FROM usuarios u
JOIN playlists pl ON u.usr_id = pl.usr_id
GROUP BY u.usr_id, u.nombre_usr
HAVING COUNT(pl.ply_id) > 1;

-- 7. Canciones con más reproducciones que el promedio global.
SELECT p.titulo_pieza, p.reproducciones
FROM piezas p
WHERE p.reproducciones > (SELECT AVG(reproducciones) FROM piezas);

-- 8. Artistas con al menos un álbum que tenga más de 3 canciones (piezas).
SELECT DISTINCT ar.nombre_artista
FROM artistas ar
JOIN albumes a ON ar.art_id = a.art_id
JOIN piezas p ON a.alb_id = p.alb_id
GROUP BY ar.art_id, ar.nombre_artista, a.alb_id
HAVING COUNT(p.pie_id) > 3;

-- 9. Usuarios que dieron like a la canción (pieza) más popular (por reproducciones).
SELECT DISTINCT u.nombre_usr
FROM likes l
JOIN usuarios u ON l.usr_id = u.usr_id
WHERE l.pie_id = (
  SELECT pie_id
  FROM piezas
  ORDER BY reproducciones DESC
  LIMIT 1
);

-- 10. Canciones (piezas) reproducidas por más de 2 usuarios distintos.
SELECT p.titulo_pieza, COUNT(DISTINCT h.usr_id) AS oyentes_unicos
FROM historial_reproduccion h
JOIN piezas p ON h.pie_id = p.pie_id
GROUP BY p.pie_id, p.titulo_pieza
HAVING COUNT(DISTINCT h.usr_id) > 2;

-- 11. Top 5 canciones (piezas) más reproducidas (por campo reproducciones).
SELECT p.titulo_pieza, p.reproducciones
FROM piezas p
ORDER BY p.reproducciones DESC
LIMIT 5;

-- 12. Cantidad total de likes por artista.
SELECT ar.nombre_artista, COUNT(l.like_id) AS total_likes
FROM artistas ar
JOIN albumes a ON ar.art_id = a.art_id
JOIN piezas p ON a.alb_id = p.alb_id
LEFT JOIN likes l ON p.pie_id = l.pie_id
GROUP BY ar.art_id, ar.nombre_artista
ORDER BY total_likes DESC;

-- 13. Promedio de duración de canciones por género (usamos periodo_musical del álbum).
SELECT a.periodo_musical, AVG(p.duracion_segundos) AS avg_duracion_seg
FROM albumes a
JOIN piezas p ON a.alb_id = p.alb_id
GROUP BY a.periodo_musical;

-- 14. Número de usuarios suscritos a cada plan.
SELECT pl.nombre_plan, COUNT(DISTINCT s.usr_id) AS suscriptores
FROM planes pl
LEFT JOIN suscripciones s ON pl.pln_id = s.pln_id
GROUP BY pl.pln_id, pl.nombre_plan
ORDER BY suscriptores DESC;

-- 15. El usuario con más reproducciones en el historial (cuentas de eventos).
SELECT u.nombre_usr, COUNT(*) AS total_reproducciones
FROM historial_reproduccion h
JOIN usuarios u ON h.usr_id = u.usr_id
GROUP BY u.usr_id, u.nombre_usr
ORDER BY total_reproducciones DESC
LIMIT 1;

-- 16. Las 10 canciones (piezas) más reproducidas (campo reproducciones).
SELECT titulo_pieza, reproducciones
FROM piezas
ORDER BY reproducciones DESC
LIMIT 10;

-- 17. Usuarios que tienen plan activo.
SELECT DISTINCT u.nombre_usr
FROM usuarios u
JOIN suscripciones s ON u.usr_id = s.usr_id
WHERE s.estado = 'Activa';

-- 18. Listar las playlists con su cantidad respectiva de canciones.
SELECT pl.nombre_playlist, COUNT(pp.pie_id) AS total_piezas
FROM playlists pl
LEFT JOIN playlist_piezas pp ON pl.ply_id = pp.ply_id
GROUP BY pl.ply_id, pl.nombre_playlist
ORDER BY total_piezas DESC;

-- 19. Listar las canciones (piezas) reproducidas el último mes.
SELECT DISTINCT p.titulo_pieza
FROM historial_reproduccion h
JOIN piezas p ON h.pie_id = p.pie_id
WHERE h.fecha_reproduccion >= (CURRENT_DATE - INTERVAL 1 MONTH);

-- 20. Usuarios que escucharon un mismo artista más de 2 veces.
SELECT u.nombre_usr, ar.nombre_artista, COUNT(*) AS veces
FROM historial_reproduccion h
JOIN piezas p ON h.pie_id = p.pie_id
JOIN albumes a ON p.alb_id = a.alb_id
JOIN artistas ar ON a.art_id = ar.art_id
JOIN usuarios u ON h.usr_id = u.usr_id
GROUP BY u.usr_id, u.nombre_usr, ar.art_id, ar.nombre_artista
HAVING COUNT(*) > 2;

-- 21. Canciones (piezas) con duración mayor al promedio.
SELECT titulo_pieza, duracion_segundos
FROM piezas
WHERE duracion_segundos > (SELECT AVG(duracion_segundos) FROM piezas);

-- 22. Álbum con más reproducciones totales (suma de sus piezas).
SELECT a.titulo_album, ar.nombre_artista, SUM(p.reproducciones) AS reproducciones_totales
FROM albumes a
JOIN piezas p ON a.alb_id = p.alb_id
JOIN artistas ar ON a.art_id = ar.art_id
GROUP BY a.alb_id, a.titulo_album, ar.nombre_artista
ORDER BY reproducciones_totales DESC
LIMIT 1;

-- 23. Género (periodo_musical) más popular según reproducciones.
SELECT a.periodo_musical, SUM(p.reproducciones) AS total_rep
FROM albumes a
JOIN piezas p ON a.alb_id = p.alb_id
GROUP BY a.periodo_musical
ORDER BY total_rep DESC
LIMIT 1;

-- 24. Usuario con más likes dados.
SELECT u.nombre_usr, COUNT(*) AS likes_dados
FROM likes l
JOIN usuarios u ON l.usr_id = u.usr_id
GROUP BY u.usr_id, u.nombre_usr
ORDER BY likes_dados DESC
LIMIT 1;

-- 25. Canciones (piezas) que nunca han sido reproducidas (en historial).
SELECT p.titulo_pieza
FROM piezas p
LEFT JOIN historial_reproduccion h ON p.pie_id = h.pie_id
WHERE h.pie_id IS NULL;

-- 26. Playlists con canciones de más de 2 géneros (periodos) diferentes.
SELECT pl.nombre_playlist, COUNT(DISTINCT a.periodo_musical) AS generos
FROM playlists pl
JOIN playlist_piezas pp ON pl.ply_id = pp.ply_id
JOIN piezas p ON pp.pie_id = p.pie_id
JOIN albumes a ON p.alb_id = a.alb_id
GROUP BY pl.ply_id, pl.nombre_playlist
HAVING COUNT(DISTINCT a.periodo_musical) > 2;

-- 27. Usuarios que escucharon canciones (piezas) de al menos 3 artistas distintos.
SELECT u.nombre_usr, COUNT(DISTINCT ar.art_id) AS artistas_distintos
FROM historial_reproduccion h
JOIN piezas p ON h.pie_id = p.pie_id
JOIN albumes a ON p.alb_id = a.alb_id
JOIN artistas ar ON a.art_id = ar.art_id
JOIN usuarios u ON h.usr_id = u.usr_id
GROUP BY u.usr_id, u.nombre_usr
HAVING COUNT(DISTINCT ar.art_id) >= 3;

-- 28. Ranking de artistas por número de oyentes únicos (según historial).
SELECT ar.nombre_artista, COUNT(DISTINCT h.usr_id) AS oyentes_unicos
FROM historial_reproduccion h
JOIN piezas p ON h.pie_id = p.pie_id
JOIN albumes a ON p.alb_id = a.alb_id
JOIN artistas ar ON a.art_id = ar.art_id
GROUP BY ar.art_id, ar.nombre_artista
ORDER BY oyentes_unicos DESC;

-- 29. Plan con mayor ingreso generado (precio * suscriptores activos).
SELECT pl.nombre_plan, pl.precio * COUNT(DISTINCT s.usr_id) AS ingreso_estimado
FROM planes pl
LEFT JOIN suscripciones s ON pl.pln_id = s.pln_id AND s.estado = 'Activa'
GROUP BY pl.pln_id, pl.nombre_plan, pl.precio
ORDER BY ingreso_estimado DESC
LIMIT 1;

-- 30. Canciones (piezas) agregadas a playlists en los últimos 7 días.
SELECT DISTINCT p.titulo_pieza, pl.nombre_playlist, pp.fecha_agregado
FROM playlist_piezas pp
JOIN piezas p ON pp.pie_id = p.pie_id
JOIN playlists pl ON pp.ply_id = pl.ply_id
WHERE pp.fecha_agregado >= (CURRENT_DATE - INTERVAL 7 DAY);

-- 31. Los 5 artistas con mayor cantidad de canciones (piezas) en la plataforma.
SELECT ar.nombre_artista, COUNT(p.pie_id) AS total_piezas
FROM artistas ar
JOIN albumes a ON ar.art_id = a.art_id
JOIN piezas p ON a.alb_id = p.alb_id
GROUP BY ar.art_id, ar.nombre_artista
ORDER BY total_piezas DESC
LIMIT 5;

-- 32. Álbumes lanzados después de 2020 con su artista.
SELECT a.titulo_album, a.fecha_lanzamiento, ar.nombre_artista
FROM albumes a
JOIN artistas ar ON a.art_id = ar.art_id
WHERE a.fecha_lanzamiento >= '2021-01-01'
ORDER BY a.fecha_lanzamiento DESC;

-- 33. Usuarios que nunca han creado una playlist.
SELECT u.nombre_usr
FROM usuarios u
LEFT JOIN playlists pl ON u.usr_id = pl.usr_id
WHERE pl.usr_id IS NULL;

-- 34. Canciones (piezas) que aparecen en más de 2 playlists distintas.
SELECT p.titulo_pieza, COUNT(DISTINCT pp.ply_id) AS playlists_distintas
FROM piezas p
JOIN playlist_piezas pp ON p.pie_id = pp.pie_id
GROUP BY p.pie_id, p.titulo_pieza
HAVING COUNT(DISTINCT pp.ply_id) > 2;

-- 35. Artistas que tienen canciones (piezas) con más de 1,000 reproducciones.
SELECT DISTINCT ar.nombre_artista
FROM artistas ar
JOIN albumes a ON ar.art_id = a.art_id
JOIN piezas p ON a.alb_id = p.alb_id
WHERE p.reproducciones > 1000;

-- 36. Top 3 de usuarios con más canciones reproducidas en total (historial).
SELECT u.nombre_usr, COUNT(*) AS total_reproducciones
FROM historial_reproduccion h
JOIN usuarios u ON h.usr_id = u.usr_id
GROUP BY u.usr_id, u.nombre_usr
ORDER BY total_reproducciones DESC
LIMIT 3;

-- 37. Playlists que contienen al menos 1 pieza de cada género (de los existentes en la BD).
SELECT pl.nombre_playlist
FROM playlists pl
JOIN playlist_piezas pp ON pl.ply_id = pp.ply_id
JOIN piezas p ON pp.pie_id = p.pie_id
JOIN albumes a ON p.alb_id = a.alb_id
GROUP BY pl.ply_id, pl.nombre_playlist
HAVING COUNT(DISTINCT a.periodo_musical) = (
  SELECT COUNT(DISTINCT a2.periodo_musical)
  FROM albumes a2
  JOIN piezas p2 ON a2.alb_id = p2.alb_id
);

-- 38. Usuarios que tienen una suscripción vencida.
SELECT DISTINCT u.nombre_usr
FROM usuarios u
JOIN suscripciones s ON u.usr_id = s.usr_id
WHERE s.estado = 'Vencida';

-- 39. Canciones (piezas) que recibieron likes de más de 3 usuarios diferentes.
SELECT p.titulo_pieza, COUNT(DISTINCT l.usr_id) AS usuarios_que_likean
FROM piezas p
JOIN likes l ON p.pie_id = l.pie_id
GROUP BY p.pie_id, p.titulo_pieza
HAVING COUNT(DISTINCT l.usr_id) > 3;

-- 40. Álbumes con la duración promedio de sus canciones (piezas).
SELECT a.titulo_album, ar.nombre_artista, AVG(p.duracion_segundos) AS avg_duracion_seg
FROM albumes a
JOIN artistas ar ON a.art_id = ar.art_id
JOIN piezas p ON a.alb_id = p.alb_id
GROUP BY a.alb_id, a.titulo_album, ar.nombre_artista;

-- 41. Artistas que no tienen ningún álbum registrado.
SELECT ar.nombre_artista
FROM artistas ar
LEFT JOIN albumes a ON ar.art_id = a.art_id
WHERE a.art_id IS NULL;

-- 42. Usuarios que nunca han dado like a una canción (pieza).
SELECT u.nombre_usr
FROM usuarios u
LEFT JOIN likes l ON u.usr_id = l.usr_id
WHERE l.usr_id IS NULL;

-- 43. Canciones (piezas) más reproducidas por cada usuario (una por usuario).
WITH por_usuario AS (
  SELECT
    h.usr_id,
    h.pie_id,
    COUNT(*) AS repeticiones,
    ROW_NUMBER() OVER (PARTITION BY h.usr_id ORDER BY COUNT(*) DESC) AS rn
  FROM historial_reproduccion h
  GROUP BY h.usr_id, h.pie_id
)
SELECT u.nombre_usr, p.titulo_pieza, pu.repeticiones
FROM por_usuario pu
JOIN usuarios u ON pu.usr_id = u.usr_id
JOIN piezas p ON pu.pie_id = p.pie_id
WHERE pu.rn = 1;

-- 44. Top 5 de canciones (piezas) más agregadas a playlists.
SELECT p.titulo_pieza, COUNT(*) AS veces_agregada
FROM playlist_piezas pp
JOIN piezas p ON pp.pie_id = p.pie_id
GROUP BY p.pie_id, p.titulo_pieza
ORDER BY veces_agregada DESC
LIMIT 5;

-- 45. Plan con menor número de usuarios suscritos.
SELECT pl.nombre_plan, COUNT(DISTINCT s.usr_id) AS suscriptores
FROM planes pl
LEFT JOIN suscripciones s ON pl.pln_id = s.pln_id
GROUP BY pl.pln_id, pl.nombre_plan
ORDER BY suscriptores ASC
LIMIT 1;

-- 46. Canciones (piezas) reproducidas por usuarios de un país específico (ej. México).
SELECT DISTINCT p.titulo_pieza
FROM historial_reproduccion h
JOIN usuarios u ON h.usr_id = u.usr_id
JOIN piezas p ON h.pie_id = p.pie_id
WHERE u.pais_usr = 'México';

-- 47. Artistas cuyo género (periodo_musical) coincide con el género más popular en reproducciones.
WITH genero_top AS (
  SELECT a.periodo_musical
  FROM albumes a
  JOIN piezas p ON a.alb_id = p.alb_id
  GROUP BY a.periodo_musical
  ORDER BY SUM(p.reproducciones) DESC
  LIMIT 1
)
SELECT ar.nombre_artista, ar.periodo_musical
FROM artistas ar
JOIN genero_top gt ON ar.periodo_musical = gt.periodo_musical;

-- 48. Usuarios que tienen al menos una playlist con más de 5 canciones (piezas).
SELECT DISTINCT u.nombre_usr
FROM usuarios u
JOIN playlists pl ON u.usr_id = pl.usr_id
JOIN playlist_piezas pp ON pl.ply_id = pp.ply_id
GROUP BY u.usr_id, u.nombre_usr, pl.ply_id
HAVING COUNT(pp.pie_id) > 5;

-- 49. Usuarios que comparten canciones en común en sus playlists (parejas de usuarios).
SELECT DISTINCT LEAST(u1.nombre_usr, u2.nombre_usr) AS usuario_a,
                GREATEST(u1.nombre_usr, u2.nombre_usr) AS usuario_b,
                COUNT(*) AS canciones_en_comun
FROM playlist_piezas pp1
JOIN playlists pl1 ON pp1.ply_id = pl1.ply_id
JOIN usuarios u1 ON pl1.usr_id = u1.usr_id
JOIN playlist_piezas pp2 ON pp1.pie_id = pp2.pie_id
JOIN playlists pl2 ON pp2.ply_id = pl2.ply_id
JOIN usuarios u2 ON pl2.usr_id = u2.usr_id
WHERE u1.usr_id < u2.usr_id
GROUP BY usuario_a, usuario_b
HAVING COUNT(*) > 0
ORDER BY canciones_en_comun DESC;

-- 50. Artistas que tienen canciones (piezas) en playlists de más de 5 usuarios diferentes.
SELECT ar.nombre_artista, COUNT(DISTINCT pl.usr_id) AS usuarios_distintos
FROM artistas ar
JOIN albumes a ON ar.art_id = a.art_id
JOIN piezas p ON a.alb_id = p.alb_id
JOIN playlist_piezas pp ON p.pie_id = pp.pie_id
JOIN playlists pl ON pp.ply_id = pl.ply_id
GROUP BY ar.art_id, ar.nombre_artista
HAVING COUNT(DISTINCT pl.usr_id) > 5
ORDER BY usuarios_distintos DESC;
