-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 25 fév. 2026 à 12:36
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `gestion_hopital`
--

DELIMITER $$
--
-- Procédures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `ajouter_patient_complet` (IN `p_nom` VARCHAR(100), IN `p_prenom` VARCHAR(100), IN `p_sexe` ENUM('Masculin','F�minin'), IN `p_date_naissance` DATE, IN `p_telephone` VARCHAR(20), IN `p_email` VARCHAR(100), IN `p_groupe_sanguin` VARCHAR(5), IN `p_statut` ENUM('actif','inactif'), IN `p_id_medecin` INT, IN `p_diagnostic` VARCHAR(255), IN `p_date_consultation` DATE, IN `p_medicament1` INT, IN `p_quantite1` INT, IN `p_duree1` VARCHAR(50), IN `p_medicament2` INT, IN `p_quantite2` INT, IN `p_duree2` VARCHAR(50), IN `p_date_entree` DATE, IN `p_date_sortie` DATE, IN `p_id_chambre` INT, IN `p_montant_facture` DOUBLE)   BEGIN
    DECLARE v_id_personne INT;
    DECLARE v_id_patient INT;
    DECLARE v_id_consultation INT;
    DECLARE v_id_ordonnance INT;
    DECLARE v_id_facture INT;

    
    INSERT INTO personne(nom, prenom, sexe, date_naissance, telephone, email)
    VALUES(p_nom, p_prenom, p_sexe, p_date_naissance, p_telephone, p_email);

    SET v_id_personne = LAST_INSERT_ID();

    
    INSERT INTO patient(date_inscription, groupe_sanguin, statut, id_personne)
    VALUES(CURDATE(), p_groupe_sanguin, p_statut, v_id_personne);

    SET v_id_patient = LAST_INSERT_ID();

    
    INSERT INTO consultation(date_consultation, diagnostic, id_patient, id_employe_medecin)
    VALUES(p_date_consultation, p_diagnostic, v_id_patient, p_id_medecin);

    SET v_id_consultation = LAST_INSERT_ID();

    
    INSERT INTO ordonnance(date_ordonnance, id_consultation)
    VALUES(CURDATE(), v_id_consultation);

    SET v_id_ordonnance = LAST_INSERT_ID();

    
    INSERT INTO ordonnance_medicament(id_ordonnance, id_medicament, quantite, duree)
    VALUES
    (v_id_ordonnance, p_medicament1, p_quantite1, p_duree1),
    (v_id_ordonnance, p_medicament2, p_quantite2, p_duree2);

    
    INSERT INTO hospitalisation(date_entree, date_sortie, id_patient, id_chambre)
    VALUES(p_date_entree, p_date_sortie, v_id_patient, p_id_chambre);

    
    INSERT INTO facture(date_facture, montant_total, id_patient)
    VALUES(CURDATE(), p_montant_facture, v_id_patient);

    SET v_id_facture = LAST_INSERT_ID();

    
    INSERT INTO paiement(date_paiement, montant, mode_paiement, id_facture)
    VALUES(CURDATE(), p_montant_facture, 'Esp�ces', v_id_facture);

END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Structure de la table `administrateur`
--

CREATE TABLE `administrateur` (
  `id_employe` int(11) NOT NULL,
  `role_admin` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `administrateur`
--

INSERT INTO `administrateur` (`id_employe`, `role_admin`) VALUES
(4, 'Superviseur g?n?ral');

-- --------------------------------------------------------

--
-- Structure de la table `adresse`
--

CREATE TABLE `adresse` (
  `id_adresse` int(11) NOT NULL,
  `avenue` varchar(100) DEFAULT NULL,
  `quartier` varchar(100) DEFAULT NULL,
  `commune` varchar(100) DEFAULT NULL,
  `ville` varchar(100) DEFAULT NULL,
  `pays` varchar(100) DEFAULT NULL,
  `id_personne` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `adresse`
--

INSERT INTO `adresse` (`id_adresse`, `avenue`, `quartier`, `commune`, `ville`, `pays`, `id_personne`) VALUES
(1, 'Av. de la Paix', 'Kiyovu', 'Gasabo', 'Kigali', 'Rwanda', 1),
(2, 'Av. des Lilas', 'Gikondo', 'Kicukiro', 'Kigali', 'Rwanda', 2),
(3, 'Av. du Lac', 'Buterere', 'Bujumbura', 'Bujumbura', 'Burundi', 3),
(4, 'Av. du Commerce', 'Gitega', 'Gitega', 'Gitega', 'Burundi', 4);

-- --------------------------------------------------------

--
-- Structure de la table `agent_entretien`
--

CREATE TABLE `agent_entretien` (
  `id_employe` int(11) NOT NULL,
  `zone_affectation` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `agent_entretien`
--

INSERT INTO `agent_entretien` (`id_employe`, `zone_affectation`) VALUES
(4, 'Bloc op?ratoire');

-- --------------------------------------------------------

--
-- Structure de la table `chambre`
--

CREATE TABLE `chambre` (
  `id_chambre` int(11) NOT NULL,
  `numero` varchar(20) DEFAULT NULL,
  `type` varchar(50) DEFAULT NULL,
  `prix_jour` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `chambre`
--

INSERT INTO `chambre` (`id_chambre`, `numero`, `type`, `prix_jour`) VALUES
(1, '101', 'Simple', 50),
(2, '102', 'Double', 80),
(3, '103', 'Suite', 120);

-- --------------------------------------------------------

--
-- Structure de la table `comptable`
--

CREATE TABLE `comptable` (
  `id_employe` int(11) NOT NULL,
  `niveau_acces` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `comptable`
--

INSERT INTO `comptable` (`id_employe`, `niveau_acces`) VALUES
(5, 'Niveau 1');

-- --------------------------------------------------------

--
-- Structure de la table `consultation`
--

CREATE TABLE `consultation` (
  `id_consultation` int(11) NOT NULL,
  `date_consultation` date DEFAULT NULL,
  `diagnostic` text DEFAULT NULL,
  `id_patient` int(11) DEFAULT NULL,
  `id_employe_medecin` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `consultation`
--

INSERT INTO `consultation` (`id_consultation`, `date_consultation`, `diagnostic`, `id_patient`, `id_employe_medecin`) VALUES
(1, '2025-12-02', 'Hypertension', 1, 4),
(2, '2025-12-06', 'Fi?vre', 2, 5),
(3, '2025-12-08', 'Migraine', 3, 6),
(4, '2025-12-17', 'Grippe', 7, 4);

-- --------------------------------------------------------

--
-- Structure de la table `employe`
--

CREATE TABLE `employe` (
  `id_employe` int(11) NOT NULL,
  `date_embauche` date DEFAULT NULL,
  `id_personne` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `employe`
--

INSERT INTO `employe` (`id_employe`, `date_embauche`, `id_personne`) VALUES
(4, '2010-06-01', 3),
(5, '2015-09-10', 2),
(6, '2020-01-05', 4);

-- --------------------------------------------------------

--
-- Structure de la table `facture`
--

CREATE TABLE `facture` (
  `id_facture` int(11) NOT NULL,
  `date_facture` date DEFAULT NULL,
  `montant_total` double DEFAULT NULL,
  `id_patient` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `facture`
--

INSERT INTO `facture` (`id_facture`, `date_facture`, `montant_total`, `id_patient`) VALUES
(1, '2025-12-03', 100, 1),
(2, '2025-12-07', 80, 2),
(3, '2025-12-09', 120, 3),
(4, '2025-12-17', 150, 7);

-- --------------------------------------------------------

--
-- Structure de la table `hospitalisation`
--

CREATE TABLE `hospitalisation` (
  `id_hospitalisation` int(11) NOT NULL,
  `date_entree` date DEFAULT NULL,
  `date_sortie` date DEFAULT NULL,
  `id_patient` int(11) DEFAULT NULL,
  `id_chambre` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `hospitalisation`
--

INSERT INTO `hospitalisation` (`id_hospitalisation`, `date_entree`, `date_sortie`, `id_patient`, `id_chambre`) VALUES
(1, '2025-12-01', '2025-12-10', 1, 1),
(2, '2025-12-05', '2025-12-12', 2, 2),
(3, '2025-12-07', '2025-12-15', 3, 3),
(4, '2025-12-17', '2025-12-22', 7, 1);

-- --------------------------------------------------------

--
-- Structure de la table `infirmier`
--

CREATE TABLE `infirmier` (
  `id_employe` int(11) NOT NULL,
  `service` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `infirmier`
--

INSERT INTO `infirmier` (`id_employe`, `service`) VALUES
(5, 'Urgences');

-- --------------------------------------------------------

--
-- Structure de la table `medecin`
--

CREATE TABLE `medecin` (
  `id_employe` int(11) NOT NULL,
  `id_specialite` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `medecin`
--

INSERT INTO `medecin` (`id_employe`, `id_specialite`) VALUES
(4, 1),
(5, 2),
(6, 3);

-- --------------------------------------------------------

--
-- Structure de la table `medicament`
--

CREATE TABLE `medicament` (
  `id_medicament` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `dosage` varchar(50) DEFAULT NULL,
  `prix` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `medicament`
--

INSERT INTO `medicament` (`id_medicament`, `nom`, `dosage`, `prix`) VALUES
(1, 'Paracetamol', '500mg', 0.5),
(2, 'Amoxicilline', '250mg', 1),
(3, 'Ibuprof?ne', '400mg', 0.75);

-- --------------------------------------------------------

--
-- Structure de la table `ordonnance`
--

CREATE TABLE `ordonnance` (
  `id_ordonnance` int(11) NOT NULL,
  `date_ordonnance` date DEFAULT NULL,
  `id_consultation` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `ordonnance`
--

INSERT INTO `ordonnance` (`id_ordonnance`, `date_ordonnance`, `id_consultation`) VALUES
(1, '2025-12-02', 1),
(2, '2025-12-06', 2),
(3, '2025-12-08', 3),
(4, '2025-12-17', 4);

-- --------------------------------------------------------

--
-- Structure de la table `ordonnance_medicament`
--

CREATE TABLE `ordonnance_medicament` (
  `id_ordonnance` int(11) NOT NULL,
  `id_medicament` int(11) NOT NULL,
  `quantite` int(11) DEFAULT NULL,
  `duree` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `ordonnance_medicament`
--

INSERT INTO `ordonnance_medicament` (`id_ordonnance`, `id_medicament`, `quantite`, `duree`) VALUES
(1, 1, 10, '5 jours'),
(2, 2, 14, '7 jours'),
(3, 3, 12, '5 jours'),
(4, 1, 10, '5 jours'),
(4, 2, 14, '7 jours');

-- --------------------------------------------------------

--
-- Structure de la table `paiement`
--

CREATE TABLE `paiement` (
  `id_paiement` int(11) NOT NULL,
  `date_paiement` date DEFAULT NULL,
  `montant` double DEFAULT NULL,
  `mode_paiement` varchar(50) DEFAULT NULL,
  `id_facture` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `paiement`
--

INSERT INTO `paiement` (`id_paiement`, `date_paiement`, `montant`, `mode_paiement`, `id_facture`) VALUES
(1, '2025-12-03', 100, 'Esp?ces', 1),
(2, '2025-12-07', 80, 'Carte', 2),
(3, '2025-12-09', 120, 'Mobile Money', 3),
(4, '2025-12-17', 150, 'Esp?ces', 4);

--
-- Déclencheurs `paiement`
--
DELIMITER $$
CREATE TRIGGER `maj_statut_patient_apres_paiement` AFTER INSERT ON `paiement` FOR EACH ROW BEGIN
    
    UPDATE patient p
    JOIN facture f ON p.id_patient = f.id_patient
    SET p.statut = 'actif'
    WHERE f.id_facture = NEW.id_facture;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Structure de la table `patient`
--

CREATE TABLE `patient` (
  `id_patient` int(11) NOT NULL,
  `date_inscription` date DEFAULT NULL,
  `groupe_sanguin` varchar(5) DEFAULT NULL,
  `statut` varchar(50) DEFAULT NULL,
  `id_personne` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `patient`
--

INSERT INTO `patient` (`id_patient`, `date_inscription`, `groupe_sanguin`, `statut`, `id_personne`) VALUES
(1, '2025-01-15', 'O+', 'actif', 1),
(2, '2025-02-20', 'A-', 'actif', 2),
(3, '2025-03-05', 'B+', 'actif', 4),
(4, '2025-01-15', 'O+', 'actif', 1),
(5, '2025-02-20', 'A-', 'actif', 2),
(6, '2025-03-05', 'B+', 'actif', 4),
(7, '2025-12-17', 'O+', 'actif', 5);

-- --------------------------------------------------------

--
-- Structure de la table `personne`
--

CREATE TABLE `personne` (
  `id_personne` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `prenom` varchar(100) NOT NULL,
  `sexe` varchar(10) DEFAULT NULL,
  `date_naissance` date DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `personne`
--

INSERT INTO `personne` (`id_personne`, `nom`, `prenom`, `sexe`, `date_naissance`, `telephone`, `email`) VALUES
(1, 'Nsabimana', 'Jean', 'Masculin', '1980-05-12', '758123456', 'jean.nsabimana@mail.com'),
(2, 'Uwase', 'Alice', 'F?minin', '1990-08-23', '758654321', 'alice.uwase@mail.com'),
(3, 'Niyonzima', 'Eric', 'Masculin', '1975-03-15', '758987654', 'eric.niyonzima@mail.com'),
(4, 'Habimana', 'Marie', 'F?minin', '1985-11-02', '758112233', 'marie.habimana@mail.com'),
(5, 'Kamana', 'Paul', 'Masculin', '1995-04-12', '758998877', 'paul.kamana@mail.com');

-- --------------------------------------------------------

--
-- Structure de la table `pharmacien`
--

CREATE TABLE `pharmacien` (
  `id_employe` int(11) NOT NULL,
  `diplome` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `pharmacien`
--

INSERT INTO `pharmacien` (`id_employe`, `diplome`) VALUES
(6, 'Dipl?me en pharmacie');

-- --------------------------------------------------------

--
-- Structure de la table `receptionniste`
--

CREATE TABLE `receptionniste` (
  `id_employe` int(11) NOT NULL,
  `poste` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `receptionniste`
--

INSERT INTO `receptionniste` (`id_employe`, `poste`) VALUES
(6, 'Accueil principal');

-- --------------------------------------------------------

--
-- Structure de la table `rendez_vous`
--

CREATE TABLE `rendez_vous` (
  `id_rendez_vous` int(11) NOT NULL,
  `date_rendez_vous` date NOT NULL,
  `heure` time NOT NULL,
  `statut` enum('prevu','annule','effectue') NOT NULL DEFAULT 'prevu',
  `id_patient` int(11) NOT NULL,
  `id_employe_medecin` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `rendez_vous`
--

INSERT INTO `rendez_vous` (`id_rendez_vous`, `date_rendez_vous`, `heure`, `statut`, `id_patient`, `id_employe_medecin`) VALUES
(1, '2025-12-01', '09:00:00', 'prevu', 1, 4),
(2, '2025-12-05', '14:00:00', 'prevu', 2, 5),
(3, '2025-12-07', '11:00:00', 'prevu', 3, 6);

-- --------------------------------------------------------

--
-- Structure de la table `specialite`
--

CREATE TABLE `specialite` (
  `id_specialite` int(11) NOT NULL,
  `nom_specialite` varchar(100) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `specialite`
--

INSERT INTO `specialite` (`id_specialite`, `nom_specialite`, `description`) VALUES
(1, 'Cardiologie', 'M?decin sp?cialiste du cour'),
(2, 'P?diatrie', 'M?decin sp?cialiste des enfants'),
(3, 'Neurologie', 'M?decin sp?cialiste du syst?me nerveux');

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `vue_consultations_completes`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `vue_consultations_completes` (
`id_consultation` int(11)
,`date_consultation` date
,`diagnostic` text
,`medecin` varchar(201)
,`specialite_medecin` varchar(100)
,`patient` varchar(201)
);

-- --------------------------------------------------------

--
-- Structure de la vue `vue_consultations_completes`
--
DROP TABLE IF EXISTS `vue_consultations_completes`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vue_consultations_completes`  AS SELECT `c`.`id_consultation` AS `id_consultation`, `c`.`date_consultation` AS `date_consultation`, `c`.`diagnostic` AS `diagnostic`, concat(`pm`.`nom`,' ',`pm`.`prenom`) AS `medecin`, `s`.`nom_specialite` AS `specialite_medecin`, concat(`pp`.`nom`,' ',`pp`.`prenom`) AS `patient` FROM ((((((`consultation` `c` join `medecin` `m` on(`c`.`id_employe_medecin` = `m`.`id_employe`)) join `employe` `e` on(`m`.`id_employe` = `e`.`id_employe`)) join `personne` `pm` on(`e`.`id_personne` = `pm`.`id_personne`)) join `specialite` `s` on(`m`.`id_specialite` = `s`.`id_specialite`)) join `patient` `pa` on(`c`.`id_patient` = `pa`.`id_patient`)) join `personne` `pp` on(`pa`.`id_personne` = `pp`.`id_personne`)) ;

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `administrateur`
--
ALTER TABLE `administrateur`
  ADD PRIMARY KEY (`id_employe`);

--
-- Index pour la table `adresse`
--
ALTER TABLE `adresse`
  ADD PRIMARY KEY (`id_adresse`),
  ADD KEY `id_personne` (`id_personne`);

--
-- Index pour la table `agent_entretien`
--
ALTER TABLE `agent_entretien`
  ADD PRIMARY KEY (`id_employe`);

--
-- Index pour la table `chambre`
--
ALTER TABLE `chambre`
  ADD PRIMARY KEY (`id_chambre`);

--
-- Index pour la table `comptable`
--
ALTER TABLE `comptable`
  ADD PRIMARY KEY (`id_employe`);

--
-- Index pour la table `consultation`
--
ALTER TABLE `consultation`
  ADD PRIMARY KEY (`id_consultation`),
  ADD KEY `id_patient` (`id_patient`),
  ADD KEY `id_employe_medecin` (`id_employe_medecin`);

--
-- Index pour la table `employe`
--
ALTER TABLE `employe`
  ADD PRIMARY KEY (`id_employe`),
  ADD KEY `id_personne` (`id_personne`);

--
-- Index pour la table `facture`
--
ALTER TABLE `facture`
  ADD PRIMARY KEY (`id_facture`),
  ADD KEY `id_patient` (`id_patient`);

--
-- Index pour la table `hospitalisation`
--
ALTER TABLE `hospitalisation`
  ADD PRIMARY KEY (`id_hospitalisation`),
  ADD KEY `id_patient` (`id_patient`),
  ADD KEY `id_chambre` (`id_chambre`);

--
-- Index pour la table `infirmier`
--
ALTER TABLE `infirmier`
  ADD PRIMARY KEY (`id_employe`);

--
-- Index pour la table `medecin`
--
ALTER TABLE `medecin`
  ADD PRIMARY KEY (`id_employe`),
  ADD KEY `id_specialite` (`id_specialite`);

--
-- Index pour la table `medicament`
--
ALTER TABLE `medicament`
  ADD PRIMARY KEY (`id_medicament`);

--
-- Index pour la table `ordonnance`
--
ALTER TABLE `ordonnance`
  ADD PRIMARY KEY (`id_ordonnance`),
  ADD KEY `id_consultation` (`id_consultation`);

--
-- Index pour la table `ordonnance_medicament`
--
ALTER TABLE `ordonnance_medicament`
  ADD PRIMARY KEY (`id_ordonnance`,`id_medicament`),
  ADD KEY `id_medicament` (`id_medicament`);

--
-- Index pour la table `paiement`
--
ALTER TABLE `paiement`
  ADD PRIMARY KEY (`id_paiement`),
  ADD KEY `id_facture` (`id_facture`);

--
-- Index pour la table `patient`
--
ALTER TABLE `patient`
  ADD PRIMARY KEY (`id_patient`),
  ADD KEY `id_personne` (`id_personne`);

--
-- Index pour la table `personne`
--
ALTER TABLE `personne`
  ADD PRIMARY KEY (`id_personne`);

--
-- Index pour la table `pharmacien`
--
ALTER TABLE `pharmacien`
  ADD PRIMARY KEY (`id_employe`);

--
-- Index pour la table `receptionniste`
--
ALTER TABLE `receptionniste`
  ADD PRIMARY KEY (`id_employe`);

--
-- Index pour la table `rendez_vous`
--
ALTER TABLE `rendez_vous`
  ADD PRIMARY KEY (`id_rendez_vous`),
  ADD KEY `id_patient` (`id_patient`),
  ADD KEY `id_employe_medecin` (`id_employe_medecin`);

--
-- Index pour la table `specialite`
--
ALTER TABLE `specialite`
  ADD PRIMARY KEY (`id_specialite`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `adresse`
--
ALTER TABLE `adresse`
  MODIFY `id_adresse` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `chambre`
--
ALTER TABLE `chambre`
  MODIFY `id_chambre` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `consultation`
--
ALTER TABLE `consultation`
  MODIFY `id_consultation` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `employe`
--
ALTER TABLE `employe`
  MODIFY `id_employe` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `facture`
--
ALTER TABLE `facture`
  MODIFY `id_facture` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `hospitalisation`
--
ALTER TABLE `hospitalisation`
  MODIFY `id_hospitalisation` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `medicament`
--
ALTER TABLE `medicament`
  MODIFY `id_medicament` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `ordonnance`
--
ALTER TABLE `ordonnance`
  MODIFY `id_ordonnance` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `paiement`
--
ALTER TABLE `paiement`
  MODIFY `id_paiement` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `patient`
--
ALTER TABLE `patient`
  MODIFY `id_patient` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `personne`
--
ALTER TABLE `personne`
  MODIFY `id_personne` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `rendez_vous`
--
ALTER TABLE `rendez_vous`
  MODIFY `id_rendez_vous` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `specialite`
--
ALTER TABLE `specialite`
  MODIFY `id_specialite` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `administrateur`
--
ALTER TABLE `administrateur`
  ADD CONSTRAINT `administrateur_ibfk_1` FOREIGN KEY (`id_employe`) REFERENCES `employe` (`id_employe`);

--
-- Contraintes pour la table `adresse`
--
ALTER TABLE `adresse`
  ADD CONSTRAINT `adresse_ibfk_1` FOREIGN KEY (`id_personne`) REFERENCES `personne` (`id_personne`);

--
-- Contraintes pour la table `agent_entretien`
--
ALTER TABLE `agent_entretien`
  ADD CONSTRAINT `agent_entretien_ibfk_1` FOREIGN KEY (`id_employe`) REFERENCES `employe` (`id_employe`);

--
-- Contraintes pour la table `comptable`
--
ALTER TABLE `comptable`
  ADD CONSTRAINT `comptable_ibfk_1` FOREIGN KEY (`id_employe`) REFERENCES `employe` (`id_employe`);

--
-- Contraintes pour la table `consultation`
--
ALTER TABLE `consultation`
  ADD CONSTRAINT `consultation_ibfk_1` FOREIGN KEY (`id_patient`) REFERENCES `patient` (`id_patient`),
  ADD CONSTRAINT `consultation_ibfk_2` FOREIGN KEY (`id_employe_medecin`) REFERENCES `medecin` (`id_employe`);

--
-- Contraintes pour la table `employe`
--
ALTER TABLE `employe`
  ADD CONSTRAINT `employe_ibfk_1` FOREIGN KEY (`id_personne`) REFERENCES `personne` (`id_personne`);

--
-- Contraintes pour la table `facture`
--
ALTER TABLE `facture`
  ADD CONSTRAINT `facture_ibfk_1` FOREIGN KEY (`id_patient`) REFERENCES `patient` (`id_patient`);

--
-- Contraintes pour la table `hospitalisation`
--
ALTER TABLE `hospitalisation`
  ADD CONSTRAINT `hospitalisation_ibfk_1` FOREIGN KEY (`id_patient`) REFERENCES `patient` (`id_patient`),
  ADD CONSTRAINT `hospitalisation_ibfk_2` FOREIGN KEY (`id_chambre`) REFERENCES `chambre` (`id_chambre`);

--
-- Contraintes pour la table `infirmier`
--
ALTER TABLE `infirmier`
  ADD CONSTRAINT `infirmier_ibfk_1` FOREIGN KEY (`id_employe`) REFERENCES `employe` (`id_employe`);

--
-- Contraintes pour la table `medecin`
--
ALTER TABLE `medecin`
  ADD CONSTRAINT `medecin_ibfk_1` FOREIGN KEY (`id_employe`) REFERENCES `employe` (`id_employe`),
  ADD CONSTRAINT `medecin_ibfk_2` FOREIGN KEY (`id_specialite`) REFERENCES `specialite` (`id_specialite`);

--
-- Contraintes pour la table `ordonnance`
--
ALTER TABLE `ordonnance`
  ADD CONSTRAINT `ordonnance_ibfk_1` FOREIGN KEY (`id_consultation`) REFERENCES `consultation` (`id_consultation`);

--
-- Contraintes pour la table `ordonnance_medicament`
--
ALTER TABLE `ordonnance_medicament`
  ADD CONSTRAINT `ordonnance_medicament_ibfk_1` FOREIGN KEY (`id_ordonnance`) REFERENCES `ordonnance` (`id_ordonnance`),
  ADD CONSTRAINT `ordonnance_medicament_ibfk_2` FOREIGN KEY (`id_medicament`) REFERENCES `medicament` (`id_medicament`);

--
-- Contraintes pour la table `paiement`
--
ALTER TABLE `paiement`
  ADD CONSTRAINT `paiement_ibfk_1` FOREIGN KEY (`id_facture`) REFERENCES `facture` (`id_facture`);

--
-- Contraintes pour la table `patient`
--
ALTER TABLE `patient`
  ADD CONSTRAINT `patient_ibfk_1` FOREIGN KEY (`id_personne`) REFERENCES `personne` (`id_personne`);

--
-- Contraintes pour la table `pharmacien`
--
ALTER TABLE `pharmacien`
  ADD CONSTRAINT `pharmacien_ibfk_1` FOREIGN KEY (`id_employe`) REFERENCES `employe` (`id_employe`);

--
-- Contraintes pour la table `receptionniste`
--
ALTER TABLE `receptionniste`
  ADD CONSTRAINT `receptionniste_ibfk_1` FOREIGN KEY (`id_employe`) REFERENCES `employe` (`id_employe`);

--
-- Contraintes pour la table `rendez_vous`
--
ALTER TABLE `rendez_vous`
  ADD CONSTRAINT `rendez_vous_ibfk_1` FOREIGN KEY (`id_patient`) REFERENCES `patient` (`id_patient`),
  ADD CONSTRAINT `rendez_vous_ibfk_2` FOREIGN KEY (`id_employe_medecin`) REFERENCES `medecin` (`id_employe`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
