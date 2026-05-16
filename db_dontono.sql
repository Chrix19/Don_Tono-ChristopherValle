-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 16, 2026 at 09:08 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_dontono`
--

-- --------------------------------------------------------

--
-- Table structure for table `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `categoria` varchar(50) DEFAULT NULL,
  `stock` int(11) DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `imagen2` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `productos`
--

INSERT INTO `productos` (`id`, `nombre`, `descripcion`, `precio`, `categoria`, `stock`, `imagen`, `imagen2`) VALUES
(1, 'Martilloncio', 'Martillo de acero resistente                        ', 9.50, 'Herramientas', 20, 'hammer.png', NULL),
(2, 'Thornillator', 'Tornillo para madera                                                ', 0.25, 'Construcción', 20000, 'screw.png', NULL),
(3, 'Llave Spanner', 'Llave ajustable', 15.00, 'Herramientas', 15, 'spanner.png', NULL),
(4, 'Woodburning Pen', 'Herramienta para grabado en madera', 25.00, 'Herramientas', 10, 'woodburning pen.png', NULL),
(5, 'Llave Wrench', 'Llave inglesa resistente', 18.00, 'Herramientas', 12, 'wrench.png', NULL),
(6, 'Llaves Allen', 'Herramienta manual metálica con sus puntas en forma hexagonal que se utiliza para aflojar o apretar tornillos Allen.', 14.99, 'Herramientas', 50, 'allen.png', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sucursales`
--

CREATE TABLE `sucursales` (
  `sucursalID` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `ubicacion` varchar(50) DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `imagen2` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sucursales`
--

INSERT INTO `sucursales` (`sucursalID`, `nombre`, `descripcion`, `ubicacion`, `imagen`, `imagen2`) VALUES
(1, 'Ferretería El Chele', 'Tu mejor aliado', 'San Miguel', 'ferreteria1.jpeg', NULL),
(2, 'Ferretería Señor de Muruhuay', 'Donde encuentras de todo', 'Santa Ana', 'ferreteria2.png', NULL),
(3, 'Ferretería Dorado', 'Todo a un buen precio', 'Cojutepeque', 'ferreteria3.jpg', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `usuarios`
--

CREATE TABLE `usuarios` (
  `usuarioID` int(11) NOT NULL,
  `nombre` varchar(25) NOT NULL,
  `correo` varchar(25) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('admin','usuario') DEFAULT 'usuario'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `usuarios`
--

INSERT INTO `usuarios` (`usuarioID`, `nombre`, `correo`, `password`, `rol`) VALUES
(1, 'Christopher', 'christopher@gmail.com', '$2y$10$ZN4MH8PWkT/0Q.1oE7jG5uMucyyweHk9RKBQFjSTn8EIA77gjxvRC', 'usuario'),
(2, 'Juan Perez', 'juanperez@gmail.com', '$2y$10$uZTEA2SRA1lezA8o0nTZT.JlS8B8JhEo3ozcaTTx3/F8hstsJJIPO', 'usuario'),
(3, 'Juan Paco Pedro', 'juanpacopedro@gmail.com', '$2y$10$jzxpPTdPBhibZiv2SrWeWuPSid4tpWpRK6kSCP1Y/cwkAZ.wBQ6em', 'usuario'),
(4, 'Juan Perez', 'hola@gmail.com', '$2y$10$3WKXgimT5f7ukRBf8ki5ueP6bxRY1OENDpcI1PtSieR6G4FntBY4O', 'usuario'),
(8, 'admin Christopher', 'admin@gmail.com', '$2y$10$L5XFj1jhnbvZw0Y2me.yQez708gNKi/roLx4t8WL.S9GeTvTBq0Ge', 'admin'),
(9, 'Chris', 'hello.world@gmail.com', '$2y$10$3az/aI5cgD5yW0oeVpOzluGbxLLh.0efBbEzDcIAByGydFYpFk65C', 'usuario');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sucursales`
--
ALTER TABLE `sucursales`
  ADD PRIMARY KEY (`sucursalID`);

--
-- Indexes for table `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`usuarioID`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `sucursales`
--
ALTER TABLE `sucursales`
  MODIFY `sucursalID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `usuarioID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
