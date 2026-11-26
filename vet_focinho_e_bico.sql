-- phpMyAdmin SQL Dump
-- version 6.0.0-dev+20260810.843def3cd8
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 23, 2026 at 06:10 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `vet_focinho_e_bico`
--

-- --------------------------------------------------------

--
-- Table structure for table `agendamento`
--

CREATE TABLE `agendamento` (
  `ID_agendamento` int NOT NULL,
  `status` varchar(50) NOT NULL,
  `data` datetime NOT NULL,
  `ID_pets` int NOT NULL,
  `ID_veterinario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `consulta`
--

CREATE TABLE `consulta` (
  `ID_consulta` int NOT NULL,
  `data` datetime NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `ID_agendamento` int DEFAULT NULL,
  `ID_pets` int NOT NULL,
  `ID_veterinario` int NOT NULL,
  `ID_fatura` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `consulta_procedimentos`
--

CREATE TABLE `consulta_procedimentos` (
  `ID_consultas_procedimentos` int NOT NULL,
  `ID_consulta` int NOT NULL,
  `ID_procedimentos` int NOT NULL,
  `ID_fatura` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `especialidades`
--

CREATE TABLE `especialidades` (
  `ID_especialidades` int NOT NULL,
  `nome` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fatura`
--

CREATE TABLE `fatura` (
  `ID_fatura` int NOT NULL,
  `data_emissao` datetime NOT NULL,
  `valor_total` decimal(10,2) NOT NULL,
  `status` varchar(50) NOT NULL,
  `ID_tutor` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pagamento`
--

CREATE TABLE `pagamento` (
  `ID_pagamento` int NOT NULL,
  `data_pagamento` datetime NOT NULL,
  `valor_pago` decimal(10,2) NOT NULL,
  `forma_pagamento` varchar(50) NOT NULL,
  `ID_fatura` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pets`
--

CREATE TABLE `pets` (
  `ID_pet` int NOT NULL,
  `nome` varchar(100) NOT NULL,
  `especie` varchar(50) NOT NULL,
  `ID_tutor` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `procedimentos`
--

CREATE TABLE `procedimentos` (
  `ID_procedimentos` int NOT NULL,
  `nome` varchar(100) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `tipo` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quantidade_vacina`
--

CREATE TABLE `quantidade_vacina` (
  `ID_quantidade_vacina` int NOT NULL,
  `data_aplicacao` date NOT NULL,
  `dose` varchar(100) NOT NULL,
  `data_proxima_dose` date DEFAULT NULL,
  `ID_pets` int NOT NULL,
  `ID_vacina` int NOT NULL,
  `ID_veterinario` int NOT NULL,
  `ID_fatura` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tutor`
--

CREATE TABLE `tutor` (
  `ID_tutor` int NOT NULL,
  `CPF` varchar(14) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vacina`
--

CREATE TABLE `vacina` (
  `ID_vacina` int NOT NULL,
  `nome` varchar(100) NOT NULL,
  `intervalo_dias` int NOT NULL,
  `valor` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `veterinario`
--

CREATE TABLE `veterinario` (
  `ID_veterinario` int NOT NULL,
  `nome` varchar(255) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `veterinario_especialidades`
--

CREATE TABLE `veterinario_especialidades` (
  `ID_VeterinarioEspecialidades` int NOT NULL,
  `ID_veterinario` int NOT NULL,
  `ID_especialidades` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `agendamento`
--
ALTER TABLE `agendamento`
  ADD PRIMARY KEY (`ID_agendamento`),
  ADD UNIQUE KEY `ID_veterinario` (`ID_veterinario`,`data`),
  ADD KEY `ID_pets` (`ID_pets`);

--
-- Indexes for table `consulta`
--
ALTER TABLE `consulta`
  ADD PRIMARY KEY (`ID_consulta`),
  ADD UNIQUE KEY `ID_agendamento` (`ID_agendamento`),
  ADD KEY `ID_pets` (`ID_pets`),
  ADD KEY `ID_veterinario` (`ID_veterinario`),
  ADD KEY `ID_fatura` (`ID_fatura`);

--
-- Indexes for table `consulta_procedimentos`
--
ALTER TABLE `consulta_procedimentos`
  ADD PRIMARY KEY (`ID_consultas_procedimentos`),
  ADD KEY `ID_consulta` (`ID_consulta`),
  ADD KEY `ID_procedimentos` (`ID_procedimentos`),
  ADD KEY `ID_fatura` (`ID_fatura`);

--
-- Indexes for table `especialidades`
--
ALTER TABLE `especialidades`
  ADD PRIMARY KEY (`ID_especialidades`);

--
-- Indexes for table `fatura`
--
ALTER TABLE `fatura`
  ADD PRIMARY KEY (`ID_fatura`),
  ADD KEY `ID_tutor` (`ID_tutor`);

--
-- Indexes for table `pagamento`
--
ALTER TABLE `pagamento`
  ADD PRIMARY KEY (`ID_pagamento`),
  ADD KEY `ID_fatura` (`ID_fatura`);

--
-- Indexes for table `pets`
--
ALTER TABLE `pets`
  ADD PRIMARY KEY (`ID_pet`),
  ADD KEY `ID_tutor` (`ID_tutor`);

--
-- Indexes for table `procedimentos`
--
ALTER TABLE `procedimentos`
  ADD PRIMARY KEY (`ID_procedimentos`);

--
-- Indexes for table `quantidade_vacina`
--
ALTER TABLE `quantidade_vacina`
  ADD PRIMARY KEY (`ID_quantidade_vacina`),
  ADD KEY `ID_pets` (`ID_pets`),
  ADD KEY `ID_vacina` (`ID_vacina`),
  ADD KEY `ID_veterinario` (`ID_veterinario`),
  ADD KEY `ID_fatura` (`ID_fatura`);

--
-- Indexes for table `tutor`
--
ALTER TABLE `tutor`
  ADD PRIMARY KEY (`ID_tutor`),
  ADD UNIQUE KEY `CPF` (`CPF`);

--
-- Indexes for table `vacina`
--
ALTER TABLE `vacina`
  ADD PRIMARY KEY (`ID_vacina`);

--
-- Indexes for table `veterinario`
--
ALTER TABLE `veterinario`
  ADD PRIMARY KEY (`ID_veterinario`);

--
-- Indexes for table `veterinario_especialidades`
--
ALTER TABLE `veterinario_especialidades`
  ADD PRIMARY KEY (`ID_VeterinarioEspecialidades`),
  ADD UNIQUE KEY `ID_veterinario` (`ID_veterinario`,`ID_especialidades`),
  ADD KEY `ID_especialidades` (`ID_especialidades`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `agendamento`
--
ALTER TABLE `agendamento`
  MODIFY `ID_agendamento` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `consulta`
--
ALTER TABLE `consulta`
  MODIFY `ID_consulta` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `consulta_procedimentos`
--
ALTER TABLE `consulta_procedimentos`
  MODIFY `ID_consultas_procedimentos` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `especialidades`
--
ALTER TABLE `especialidades`
  MODIFY `ID_especialidades` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fatura`
--
ALTER TABLE `fatura`
  MODIFY `ID_fatura` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pagamento`
--
ALTER TABLE `pagamento`
  MODIFY `ID_pagamento` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pets`
--
ALTER TABLE `pets`
  MODIFY `ID_pet` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `procedimentos`
--
ALTER TABLE `procedimentos`
  MODIFY `ID_procedimentos` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quantidade_vacina`
--
ALTER TABLE `quantidade_vacina`
  MODIFY `ID_quantidade_vacina` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tutor`
--
ALTER TABLE `tutor`
  MODIFY `ID_tutor` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `vacina`
--
ALTER TABLE `vacina`
  MODIFY `ID_vacina` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `veterinario`
--
ALTER TABLE `veterinario`
  MODIFY `ID_veterinario` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `veterinario_especialidades`
--
ALTER TABLE `veterinario_especialidades`
  MODIFY `ID_VeterinarioEspecialidades` int NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `agendamento`
--
ALTER TABLE `agendamento`
  ADD CONSTRAINT `agendamento_ibfk_1` FOREIGN KEY (`ID_pets`) REFERENCES `pets` (`ID_pet`),
  ADD CONSTRAINT `agendamento_ibfk_2` FOREIGN KEY (`ID_veterinario`) REFERENCES `veterinario` (`ID_veterinario`);

--
-- Constraints for table `consulta`
--
ALTER TABLE `consulta`
  ADD CONSTRAINT `consulta_ibfk_1` FOREIGN KEY (`ID_agendamento`) REFERENCES `agendamento` (`ID_agendamento`),
  ADD CONSTRAINT `consulta_ibfk_2` FOREIGN KEY (`ID_pets`) REFERENCES `pets` (`ID_pet`),
  ADD CONSTRAINT `consulta_ibfk_3` FOREIGN KEY (`ID_veterinario`) REFERENCES `veterinario` (`ID_veterinario`),
  ADD CONSTRAINT `consulta_ibfk_4` FOREIGN KEY (`ID_fatura`) REFERENCES `fatura` (`ID_fatura`);

--
-- Constraints for table `consulta_procedimentos`
--
ALTER TABLE `consulta_procedimentos`
  ADD CONSTRAINT `consulta_procedimentos_ibfk_1` FOREIGN KEY (`ID_consulta`) REFERENCES `consulta` (`ID_consulta`),
  ADD CONSTRAINT `consulta_procedimentos_ibfk_2` FOREIGN KEY (`ID_procedimentos`) REFERENCES `procedimentos` (`ID_procedimentos`),
  ADD CONSTRAINT `consulta_procedimentos_ibfk_3` FOREIGN KEY (`ID_fatura`) REFERENCES `fatura` (`ID_fatura`);

--
-- Constraints for table `fatura`
--
ALTER TABLE `fatura`
  ADD CONSTRAINT `fatura_ibfk_1` FOREIGN KEY (`ID_tutor`) REFERENCES `tutor` (`ID_tutor`);

--
-- Constraints for table `pagamento`
--
ALTER TABLE `pagamento`
  ADD CONSTRAINT `pagamento_ibfk_1` FOREIGN KEY (`ID_fatura`) REFERENCES `fatura` (`ID_fatura`);

--
-- Constraints for table `pets`
--
ALTER TABLE `pets`
  ADD CONSTRAINT `pets_ibfk_1` FOREIGN KEY (`ID_tutor`) REFERENCES `tutor` (`ID_tutor`);

--
-- Constraints for table `quantidade_vacina`
--
ALTER TABLE `quantidade_vacina`
  ADD CONSTRAINT `quantidade_vacina_ibfk_1` FOREIGN KEY (`ID_pets`) REFERENCES `pets` (`ID_pet`),
  ADD CONSTRAINT `quantidade_vacina_ibfk_2` FOREIGN KEY (`ID_vacina`) REFERENCES `vacina` (`ID_vacina`),
  ADD CONSTRAINT `quantidade_vacina_ibfk_3` FOREIGN KEY (`ID_veterinario`) REFERENCES `veterinario` (`ID_veterinario`),
  ADD CONSTRAINT `quantidade_vacina_ibfk_4` FOREIGN KEY (`ID_fatura`) REFERENCES `fatura` (`ID_fatura`);

--
-- Constraints for table `veterinario_especialidades`
--
ALTER TABLE `veterinario_especialidades`
  ADD CONSTRAINT `veterinario_especialidades_ibfk_1` FOREIGN KEY (`ID_veterinario`) REFERENCES `veterinario` (`ID_veterinario`),
  ADD CONSTRAINT `veterinario_especialidades_ibfk_2` FOREIGN KEY (`ID_especialidades`) REFERENCES `especialidades` (`ID_especialidades`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
