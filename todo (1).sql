-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Gegenereerd op: 05 aug 2026 om 22:14
-- Serverversie: 10.4.32-MariaDB
-- PHP-versie: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `todo`
--

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `info`
--

CREATE TABLE `info` (
  `taken` varchar(5000) NOT NULL,
  `stats` varchar(1000) NOT NULL,
  `settings` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `settings`
--

CREATE TABLE `settings` (
  `thema` int(2) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `settings`
--

INSERT INTO `settings` (`thema`, `user_id`) VALUES
(1, 3),
(1, 4);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `taken`
--

CREATE TABLE `taken` (
  `id` int(11) NOT NULL,
  `titel` varchar(255) NOT NULL,
  `afgerond` tinyint(1) DEFAULT 0,
  `prioriteit` int(11) DEFAULT 3,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `taken`
--

INSERT INTO `taken` (`id`, `titel`, `afgerond`, `prioriteit`, `user_id`) VALUES
(1, 'Test taak', 0, 1, 1),
(2, 'gg', 0, 2, 0),
(3, 'sefgsdfsd', 0, 3, 0),
(4, 'gg', 0, 3, 3),
(5, 'test', 0, 3, 3),
(6, 'cssdd', 0, 1, 3),
(7, 'cas', 0, 3, 3),
(8, 'asdsd', 0, 3, 3),
(9, 'cdc', 1, 3, 3),
(10, 'wergfdf', 0, 3, 4);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `gebruiker` varchar(50) NOT NULL,
  `status` varchar(50) NOT NULL,
  `wachtwoord` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `gemaakt_op` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `users`
--

INSERT INTO `users` (`id`, `gebruiker`, `status`, `wachtwoord`, `email`, `gemaakt_op`) VALUES
(1, 'owner', 'owner', 'test', '@gmail', '2026-06-03 18:29:04'),
(3, 'test', 'dummy', '$2y$10$0.hKUFm05AN4lWK5yXDgluJwsSjKzxEkqplgG5PDplcuUfBPHXxpa', 'test@g.com', '2026-06-03 18:29:04'),
(4, '12345678', '', '$2y$10$GHtE3JUpKZxYXNahvnm9QOsxfhgIrVwuntKsupyAdTwL.0wp.QZXe', '', '2026-06-16 10:56:15'),
(5, 'demo', '', '$2y$10$fvBqE7gdhotWOmOdIE.s2OcRQ8kpxOJ2vpHPsG7mdmYnIihOUHTre', 'demo@demo.com', '2026-08-05 19:35:23');

--
-- Indexen voor geëxporteerde tabellen
--

--
-- Indexen voor tabel `settings`
--
ALTER TABLE `settings`
  ADD KEY `fk_settings_user` (`user_id`);

--
-- Indexen voor tabel `taken`
--
ALTER TABLE `taken`
  ADD PRIMARY KEY (`id`);

--
-- Indexen voor tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT voor geëxporteerde tabellen
--

--
-- AUTO_INCREMENT voor een tabel `taken`
--
ALTER TABLE `taken`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT voor een tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Beperkingen voor geëxporteerde tabellen
--

--
-- Beperkingen voor tabel `settings`
--
ALTER TABLE `settings`
  ADD CONSTRAINT `fk_settings_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
