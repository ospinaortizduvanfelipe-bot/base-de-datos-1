-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 23-09-2025 a las 02:26:25
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `base_de_datos`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `numDocum` bigint(20) NOT NULL,
  `idTipoDocum` int(11) DEFAULT NULL,
  `nom` varchar(30) DEFAULT NULL,
  `telefono` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`numDocum`, `idTipoDocum`, `nom`, `telefono`) VALUES
(1106126546, 1, 'albaro', 2232134133),
(1233214543, 4, 'alejandra', 3124643959),
(1234567890, 2, 'andres', 3009826644),
(9431231892, 3, 'andres', 3223637781);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ingresosalida`
--

CREATE TABLE `ingresosalida` (
  `idEstacionamiento` int(11) NOT NULL,
  `numDocum` bigint(20) DEFAULT NULL,
  `placa` varchar(8) DEFAULT NULL,
  `idtarrifa` int(11) DEFAULT NULL,
  `fechingreso` datetime DEFAULT NULL,
  `fechSalida` datetime DEFAULT NULL,
  `total` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ingresosalida`
--

INSERT INTO `ingresosalida` (`idEstacionamiento`, `numDocum`, `placa`, `idtarrifa`, `fechingreso`, `fechSalida`, `total`) VALUES
(1, 1106126546, 'ABC123', 1, '2025-09-20 08:00:00', '2025-09-20 18:00:00', 300000),
(2, 1233214543, 'CAM789', 2, '2025-09-22 09:01:29', '2025-09-23 10:00:00', 100000),
(3, 1234567890, 'CAR123', 3, '2025-10-02 10:11:12', '2025-10-03 12:00:00', 102030),
(4, 9431231892, 'GHI789', 4, '2025-11-01 01:12:23', '2025-11-02 02:34:23', 230000);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `marca`
--

CREATE TABLE `marca` (
  `idMarca` int(11) NOT NULL,
  `marca` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `marca`
--

INSERT INTO `marca` (`idMarca`, `marca`) VALUES
(1, 'Toyota'),
(2, 'Honda'),
(3, 'FOrd'),
(4, 'Mercedes'),
(5, 'Audi'),
(6, 'Kia'),
(7, 'Suzuki'),
(8, 'Mazda');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tarrifa`
--

CREATE TABLE `tarrifa` (
  `idTarrifa` int(11) NOT NULL,
  `idTipoVehiculo` int(15) DEFAULT NULL,
  `precio` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tarrifa`
--

INSERT INTO `tarrifa` (`idTarrifa`, `idTipoVehiculo`, `precio`) VALUES
(1, 1, 5000000),
(2, 3, 7000000),
(3, 2, 367890),
(4, 5, 102300);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipodocum`
--

CREATE TABLE `tipodocum` (
  `idTipoDocum` int(11) NOT NULL,
  `tipoDoc` varchar(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipodocum`
--

INSERT INTO `tipodocum` (`idTipoDocum`, `tipoDoc`) VALUES
(1, 'RC'),
(2, 'TI'),
(3, 'CEDC'),
(4, 'PPT'),
(5, 'CE'),
(6, 'VISE');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipovehiculo`
--

CREATE TABLE `tipovehiculo` (
  `idTipoVehiculo` int(11) NOT NULL,
  `tipovehi` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipovehiculo`
--

INSERT INTO `tipovehiculo` (`idTipoVehiculo`, `tipovehi`) VALUES
(1, 'Campero'),
(2, 'Autobus'),
(3, 'Motocicleta'),
(4, 'Camion'),
(5, 'Furgoneta');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vehiculo`
--

CREATE TABLE `vehiculo` (
  `placa` varchar(8) NOT NULL,
  `idMarca` int(10) DEFAULT NULL,
  `idTipVehiculo` int(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `vehiculo`
--

INSERT INTO `vehiculo` (`placa`, `idMarca`, `idTipVehiculo`) VALUES
('ABC123', 1, 1),
('CAM789', 4, 3),
('CAR123', 8, 5),
('GHI789', 2, 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`numDocum`),
  ADD KEY `idTipoDocum` (`idTipoDocum`);

--
-- Indices de la tabla `ingresosalida`
--
ALTER TABLE `ingresosalida`
  ADD PRIMARY KEY (`idEstacionamiento`),
  ADD KEY `numDocum` (`numDocum`),
  ADD KEY `placa` (`placa`),
  ADD KEY `idtarrifa` (`idtarrifa`);

--
-- Indices de la tabla `marca`
--
ALTER TABLE `marca`
  ADD PRIMARY KEY (`idMarca`);

--
-- Indices de la tabla `tarrifa`
--
ALTER TABLE `tarrifa`
  ADD PRIMARY KEY (`idTarrifa`),
  ADD KEY `idTipoVehiculo` (`idTipoVehiculo`);

--
-- Indices de la tabla `tipodocum`
--
ALTER TABLE `tipodocum`
  ADD PRIMARY KEY (`idTipoDocum`);

--
-- Indices de la tabla `tipovehiculo`
--
ALTER TABLE `tipovehiculo`
  ADD PRIMARY KEY (`idTipoVehiculo`);

--
-- Indices de la tabla `vehiculo`
--
ALTER TABLE `vehiculo`
  ADD PRIMARY KEY (`placa`),
  ADD KEY `idMarca` (`idMarca`),
  ADD KEY `idTipVehiculo` (`idTipVehiculo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `ingresosalida`
--
ALTER TABLE `ingresosalida`
  MODIFY `idEstacionamiento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `marca`
--
ALTER TABLE `marca`
  MODIFY `idMarca` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `tarrifa`
--
ALTER TABLE `tarrifa`
  MODIFY `idTarrifa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `tipodocum`
--
ALTER TABLE `tipodocum`
  MODIFY `idTipoDocum` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `tipovehiculo`
--
ALTER TABLE `tipovehiculo`
  MODIFY `idTipoVehiculo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD CONSTRAINT `cliente_ibfk_1` FOREIGN KEY (`idTipoDocum`) REFERENCES `tipodocum` (`idTipoDocum`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `ingresosalida`
--
ALTER TABLE `ingresosalida`
  ADD CONSTRAINT `ingresosalida_ibfk_1` FOREIGN KEY (`numDocum`) REFERENCES `cliente` (`numDocum`),
  ADD CONSTRAINT `ingresosalida_ibfk_2` FOREIGN KEY (`placa`) REFERENCES `vehiculo` (`placa`),
  ADD CONSTRAINT `ingresosalida_ibfk_3` FOREIGN KEY (`idtarrifa`) REFERENCES `tarrifa` (`idTarrifa`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `tarrifa`
--
ALTER TABLE `tarrifa`
  ADD CONSTRAINT `tarrifa_ibfk_1` FOREIGN KEY (`idTipoVehiculo`) REFERENCES `tipovehiculo` (`idTipoVehiculo`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `vehiculo`
--
ALTER TABLE `vehiculo`
  ADD CONSTRAINT `vehiculo_ibfk_1` FOREIGN KEY (`idMarca`) REFERENCES `marca` (`idMarca`),
  ADD CONSTRAINT `vehiculo_ibfk_2` FOREIGN KEY (`idTipVehiculo`) REFERENCES `tipovehiculo` (`idTipoVehiculo`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
