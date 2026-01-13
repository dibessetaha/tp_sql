-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 13, 2026 at 10:31 AM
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
-- Database: `ecommerce_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `avis`
--

CREATE TABLE `avis` (
  `id` int(11) NOT NULL,
  `utilisateur_id` int(11) NOT NULL,
  `produit_id` int(11) NOT NULL,
  `note` int(11) NOT NULL,
  `commentaire` text DEFAULT NULL,
  `date_creation` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `avis`
--

INSERT INTO `avis` (`id`, `utilisateur_id`, `produit_id`, `note`, `commentaire`, `date_creation`) VALUES
(1, 1, 1, 5, 'Excellent ordinateur, très performant et silencieux!', '2026-01-13 09:29:44'),
(2, 1, 5, 4, 'Bonne souris ergonomique, un peu chère mais ça vaut le coup', '2026-01-13 09:29:44'),
(3, 2, 2, 5, 'iPhone parfait, la qualité Apple comme toujours', '2026-01-13 09:29:44'),
(4, 3, 6, 5, 'Meilleur clavier mécanique que j\'ai utilisé', '2026-01-13 09:29:44'),
(5, 3, 8, 4, 'Bonne qualité audio, mais le prix est élevé', '2026-01-13 09:29:44'),
(6, 4, 9, 5, 'PS5 incroyable! Les graphismes sont époustouflants', '2026-01-13 09:29:44'),
(7, 5, 3, 4, 'Très bon smartphone, bon rapport qualité/prix', '2026-01-13 09:29:44');

-- --------------------------------------------------------

--
-- Table structure for table `commandes`
--

CREATE TABLE `commandes` (
  `id` int(11) NOT NULL,
  `utilisateur_id` int(11) NOT NULL,
  `date_commande` timestamp NOT NULL DEFAULT current_timestamp(),
  `statut` varchar(50) DEFAULT 'en_attente',
  `montant_total` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `commandes`
--

INSERT INTO `commandes` (`id`, `utilisateur_id`, `date_commande`, `statut`, `montant_total`) VALUES
(1, 1, '2026-01-13 09:29:44', 'livree', 1389.98),
(2, 2, '2026-01-13 09:29:44', 'en_preparation', 1199.99),
(3, 3, '2026-01-13 09:29:44', 'expediee', 629.98),
(4, 1, '2026-01-13 09:29:44', 'validee', 899.99),
(5, 4, '2026-01-13 09:29:44', 'annulee', 849.98),
(6, 1, '2026-01-13 09:29:47', 'en_attente', 1379.97);

-- --------------------------------------------------------

--
-- Table structure for table `journaux_activite`
--

CREATE TABLE `journaux_activite` (
  `id` int(11) NOT NULL,
  `utilisateur_id` int(11) DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `horodatage` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `journaux_activite`
--

INSERT INTO `journaux_activite` (`id`, `utilisateur_id`, `action`, `horodatage`) VALUES
(1, 1, 'connexion', '2026-01-13 09:29:44'),
(2, 1, 'ajout_panier', '2026-01-13 09:29:44'),
(3, 1, 'validation_commande', '2026-01-13 09:29:44'),
(4, 2, 'connexion', '2026-01-13 09:29:44'),
(5, 2, 'ajout_panier', '2026-01-13 09:29:44'),
(6, 3, 'inscription', '2026-01-13 09:29:44'),
(7, 3, 'connexion', '2026-01-13 09:29:44'),
(8, 1, 'ajout_avis', '2026-01-13 09:29:44'),
(9, 4, 'connexion', '2026-01-13 09:29:44'),
(10, 5, 'connexion', '2026-01-13 09:29:44'),
(11, 1, 'validation_commande', '2026-01-13 09:29:47'),
(12, 4, 'annulation_commande', '2026-01-13 09:29:47');

-- --------------------------------------------------------

--
-- Table structure for table `lignes_commandes`
--

CREATE TABLE `lignes_commandes` (
  `id` int(11) NOT NULL,
  `commande_id` int(11) NOT NULL,
  `produit_id` int(11) NOT NULL,
  `quantite` int(11) NOT NULL,
  `prix_unitaire` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lignes_commandes`
--

INSERT INTO `lignes_commandes` (`id`, `commande_id`, `produit_id`, `quantite`, `prix_unitaire`) VALUES
(1, 1, 1, 1, 1299.99),
(2, 1, 5, 1, 89.99),
(3, 2, 2, 1, 1199.99),
(4, 3, 6, 1, 179.99),
(5, 3, 8, 1, 279.99),
(6, 3, 5, 2, 89.99),
(7, 4, 3, 1, 899.99),
(8, 5, 9, 1, 499.99),
(9, 5, 8, 1, 279.99),
(10, 5, 5, 1, 89.99),
(11, 6, 2, 1, 1199.99),
(12, 6, 5, 2, 89.99);

-- --------------------------------------------------------

--
-- Table structure for table `produits`
--

CREATE TABLE `produits` (
  `id` int(11) NOT NULL,
  `nom` varchar(200) NOT NULL,
  `prix` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `produits`
--

INSERT INTO `produits` (`id`, `nom`, `prix`, `stock`, `description`) VALUES
(1, 'Laptop Dell XPS 15', 1299.99, 15, 'Ordinateur portable haute performance'),
(2, 'iPhone 15 Pro', 1199.99, 29, 'Smartphone Apple dernière génération'),
(3, 'Samsung Galaxy S24', 899.99, 25, 'Smartphone Android premium'),
(4, 'MacBook Air M2', 1099.99, 10, 'Ordinateur portable Apple'),
(5, 'Souris Logitech MX Master 3', 89.99, 49, 'Souris sans fil ergonomique'),
(6, 'Clavier Corsair K95', 179.99, 20, 'Clavier gaming RGB'),
(7, 'Écran Dell 27\"', 549.99, 12, 'Moniteur 4K IPS'),
(8, 'AirPods Pro 2', 279.99, 41, 'Écouteurs sans fil avec réduction de bruit'),
(9, 'PlayStation 5', 499.99, 9, 'Console de jeux nouvelle génération'),
(10, 'Nintendo Switch OLED', 349.99, 18, 'Console portable et salon');

-- --------------------------------------------------------

--
-- Table structure for table `utilisateurs`
--

CREATE TABLE `utilisateurs` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `mot_de_passe` varchar(255) NOT NULL,
  `date_creation` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `utilisateurs`
--

INSERT INTO `utilisateurs` (`id`, `nom`, `email`, `mot_de_passe`, `date_creation`) VALUES
(1, 'Dibesse Mohamed', 'dibesse@example.com', '$2y$10$hashedpassword1', '2026-01-13 09:29:44'),
(2, 'Marie Dupont', 'marie.dupont@example.com', '$2y$10$hashedpassword2', '2026-01-13 09:29:44'),
(3, 'Pierre Martin', 'pierre.martin@example.com', '$2y$10$hashedpassword3', '2026-01-13 09:29:44'),
(4, 'Sophie Bernard', 'sophie.bernard@example.com', '$2y$10$hashedpassword4', '2026-01-13 09:29:44'),
(5, 'Lucas Petit', 'lucas.petit@example.com', '$2y$10$hashedpassword5', '2026-01-13 09:29:44');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `avis`
--
ALTER TABLE `avis`
  ADD PRIMARY KEY (`id`),
  ADD KEY `utilisateur_id` (`utilisateur_id`),
  ADD KEY `produit_id` (`produit_id`);

--
-- Indexes for table `commandes`
--
ALTER TABLE `commandes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `utilisateur_id` (`utilisateur_id`);

--
-- Indexes for table `journaux_activite`
--
ALTER TABLE `journaux_activite`
  ADD PRIMARY KEY (`id`),
  ADD KEY `utilisateur_id` (`utilisateur_id`);

--
-- Indexes for table `lignes_commandes`
--
ALTER TABLE `lignes_commandes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `commande_id` (`commande_id`),
  ADD KEY `produit_id` (`produit_id`);

--
-- Indexes for table `produits`
--
ALTER TABLE `produits`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `utilisateurs`
--
ALTER TABLE `utilisateurs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `avis`
--
ALTER TABLE `avis`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `commandes`
--
ALTER TABLE `commandes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `journaux_activite`
--
ALTER TABLE `journaux_activite`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `lignes_commandes`
--
ALTER TABLE `lignes_commandes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `produits`
--
ALTER TABLE `produits`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `utilisateurs`
--
ALTER TABLE `utilisateurs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `avis`
--
ALTER TABLE `avis`
  ADD CONSTRAINT `avis_ibfk_1` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`),
  ADD CONSTRAINT `avis_ibfk_2` FOREIGN KEY (`produit_id`) REFERENCES `produits` (`id`);

--
-- Constraints for table `commandes`
--
ALTER TABLE `commandes`
  ADD CONSTRAINT `commandes_ibfk_1` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`);

--
-- Constraints for table `journaux_activite`
--
ALTER TABLE `journaux_activite`
  ADD CONSTRAINT `journaux_activite_ibfk_1` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`);

--
-- Constraints for table `lignes_commandes`
--
ALTER TABLE `lignes_commandes`
  ADD CONSTRAINT `lignes_commandes_ibfk_1` FOREIGN KEY (`commande_id`) REFERENCES `commandes` (`id`),
  ADD CONSTRAINT `lignes_commandes_ibfk_2` FOREIGN KEY (`produit_id`) REFERENCES `produits` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
