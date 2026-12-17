-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Temps de generació: 17-12-2026 a les 16:30:25
-- Versió del servidor: 10.4.32-MariaDB
-- Versió de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de dades: `futbol_actual`
--

-- --------------------------------------------------------

--
-- Estructura de la taula `cerques`
--

CREATE TABLE `cerques` (
  `id` int(11) NOT NULL,
  `terme_cerca` varchar(255) NOT NULL,
  `usuari_id` int(11) DEFAULT NULL,
  `data_cerca` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de la taula `partits`
--

CREATE TABLE `partits` (
  `id` int(11) NOT NULL,
  `titol` varchar(255) NOT NULL,
  `escut1` varchar(255) NOT NULL,
  `alt1` varchar(100) NOT NULL,
  `resultat` varchar(20) NOT NULL,
  `escut2` varchar(255) NOT NULL,
  `alt2` varchar(100) NOT NULL,
  `data_partit` date DEFAULT NULL,
  `usuari_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Bolcament de dades per a la taula `partits`
--

INSERT INTO `partits` (`id`, `titol`, `escut1`, `alt1`, `resultat`, `escut2`, `alt2`, `data_partit`, `usuari_id`) VALUES
(1, 'SEMIFINALS - CHAMPIONS LEAGUE<br><br>PSG vs BAYERN MUNICH', '../img/Escuts/Resta/escut-psg.webp', 'Escut PSG resum 1', '5 - 4', '../img/Escuts/Resta/escut-bayern.webp', 'Escut Bayern resum 1', '2026-04-28', 2),
(2, 'QUARTS DE FINAL - CHAMPIONS LEAGUE<br><br>BAYERN MUNICH vs REAL MADRID', '../img/Escuts/Resta/escut-bayern.webp', 'Escut Bayern resum 2', '4 - 3', '../img/Escuts/España/escut-madrid.webp', 'Escut Madrid resum 2', '2026-04-15', 2),
(3, 'FINAL - SUPERCOPA DE ESPAÑA<br><br>FC BARCELONA vs REAL MADRID', '../img/Escuts/España/escut-barça.webp', 'Escut Barça resum 3', '3 - 2', '../img/Escuts/España/escut-madrid.webp', 'Escut Madrid resum 3', '2026-01-11', 2),
(4, 'FASE DE GRUPS - CHAMPIONS LEAGUE<br><br>JUVENTUS vs BORUSSIA DORTMUND', '../img/Escuts/Italia/escut-juventus.webp', 'Escut Juventus resum 4', '4 - 4', '../img/Escuts/Resta/escut-dortmund.webp', 'Escut Dortmund resum 4', '2025-09-16', 2),
(5, 'VUITENS DE FINAL - CHAMPIONS LEAGUE<br><br>FC BARCELONA vs NEWCASTLE UNITED', '../img/Escuts/España/escut-barça.webp', 'Escut Barça resum 5', '7 - 2', '../img/Escuts/Inglaterra/escut-newcastle.webp', 'Escut Newcastle resum 5', '2026-03-18', 2),
(6, 'JORNADA 3 - SERIE A<br><br>JUVENTUS vs INTER DE MILAN', '../img/Escuts/Italia/escut-juventus.webp', 'Escut Juventus resum 6', '4 - 3', '../img/Escuts/Italia/escut-interMilan.webp', 'Escut Inter de Milan resum 6', '2025-09-13', 2),
(7, 'VUITENS DE FINAL - MUNDIAL<br><br>MÈXIC vs ANGLATERRA', '../img/Escuts/Seleccions/escut-mexico.webp', 'Escut Mèxic resum 7', '2 - 3', '../img/Escuts/Seleccions/escut-inglaterra.webp', 'Escut Anglaterra resum 7', '2026-07-06', 2),
(8, 'VUITENS DE FINAL - MUNDIAL<br><br>ARGENTINA vs EGIPTE', '../img/Escuts/Seleccions/escut-argentina.webp', 'Escut Argentina resum 8', '3 - 2', '../img/Escuts/Seleccions/escut-egipte.webp', 'Escut Egipte resum 8', '2026-07-07', 2),
(9, 'TERCER LLOC - MUNDIAL<br><br>FRANÇA vs ANGLATERRA', '../img/Escuts/Seleccions/escut-frança.webp', 'Escut França resum 9', '4 - 6', '../img/Escuts/Seleccions/escut-inglaterra.webp', 'Escut Anglaterra resum 9', '2026-07-18', 2),
(10, 'FASE DE GRUPS - MUNDIAL<br><br>ANGLATERRA vs CROACIA', '../img/Escuts/Seleccions/escut-inglaterra.webp', 'Escut Anglaterra resum 10', '4 - 2', '../img/Escuts/Seleccions/escut-croacia.webp', 'Escut Croacia resum 10', '2026-06-17', 2);

-- --------------------------------------------------------

--
-- Estructura de la taula `usuaris`
--

CREATE TABLE `usuaris` (
  `id` int(11) NOT NULL,
  `nom_usuari` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `github_id` varchar(100) DEFAULT NULL,
  `contrasenya` varchar(255) DEFAULT NULL,
  `data_registre` timestamp NOT NULL DEFAULT current_timestamp(),
  `remember_token` varchar(255) DEFAULT NULL,
  `avatar` varchar(255) NOT NULL DEFAULT 'img/avatars/default.webp',
  `rol` enum('usuari','admin') NOT NULL DEFAULT 'usuari'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Bolcament de dades per a la taula `usuaris`
--

INSERT INTO `usuaris` (`id`, `nom_usuari`, `email`, `github_id`, `contrasenya`, `data_registre`, `remember_token`, `avatar`, `rol`) VALUES
(2, 'oriol', 'oriolfret@gmail.com', NULL, '$2y$10$MMFXCvRAxB8pJz1ZgJn9kO08L4rwCm6LOOD7QeZFLo.lAry0tmBtq', '2026-12-02 17:26:25', NULL, 'img/avatars/avatar_2_1797448028.webp', 'admin'),
(6, 'Castella', 'o.fret@sapalomera.cat', NULL, '$2y$10$nXoyvzsKJnN.HIGmXA4j8OZhPtlcxsuE7HihhsjSSyyuBnuRWrqSe', '2026-12-16 18:27:00', NULL, 'img/avatars/default.webp', 'usuari');

--
-- Índexs per a les taules bolcades
--

--
-- Índexs per a la taula `cerques`
--
ALTER TABLE `cerques`
  ADD PRIMARY KEY (`id`);

--
-- Índexs per a la taula `partits`
--
ALTER TABLE `partits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_partits_usuari` (`usuari_id`);

--
-- Índexs per a la taula `usuaris`
--
ALTER TABLE `usuaris`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user` (`nom_usuari`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `github_id` (`github_id`);

--
-- AUTO_INCREMENT per les taules bolcades
--

--
-- AUTO_INCREMENT per la taula `cerques`
--
ALTER TABLE `cerques`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la taula `partits`
--
ALTER TABLE `partits`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT per la taula `usuaris`
--
ALTER TABLE `usuaris`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Restriccions per a les taules bolcades
--

--
-- Restriccions per a la taula `partits`
--
ALTER TABLE `partits`
  ADD CONSTRAINT `fk_partits_usuari` FOREIGN KEY (`usuari_id`) REFERENCES `usuaris` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
