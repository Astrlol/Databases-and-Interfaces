-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema kirjasto
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema kirjasto
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `kirjasto` DEFAULT CHARACTER SET utf8 ;
USE `kirjasto` ;

-- -----------------------------------------------------
-- Table `kirjasto`.`Tekija`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `kirjasto`.`Tekija` (
  `idTekija` INT NOT NULL AUTO_INCREMENT,
  `Etunimi` VARCHAR(45) NOT NULL,
  `Sukunimi` VARCHAR(45) NOT NULL,
  `Syntymavuosi` INT UNSIGNED NULL,
  PRIMARY KEY (`idTekija`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `kirjasto`.`Teos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `kirjasto`.`Teos` (
  `idTeos` INT NOT NULL AUTO_INCREMENT,
  `Nimi` VARCHAR(45) NOT NULL,
  `Julkaisuviosi` INT UNSIGNED NULL,
  `Kieli` VARCHAR(45) NULL,
  PRIMARY KEY (`idTeos`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `kirjasto`.`Tekija_has_Teos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `kirjasto`.`Tekija_has_Teos` (
  `Tekija_idTekija` INT NOT NULL,
  `Teos_idTeos` INT NOT NULL,
  `Rooli` VARCHAR(45) NULL DEFAULT 'kirjailija',
  PRIMARY KEY (`Tekija_idTekija`, `Teos_idTeos`),
  INDEX `fk_Tekija_has_Teos_Teos1_idx` (`Teos_idTeos` ASC) VISIBLE,
  INDEX `fk_Tekija_has_Teos_Tekija_idx` (`Tekija_idTekija` ASC) VISIBLE,
  CONSTRAINT `fk_Tekija_has_Teos_Tekija`
    FOREIGN KEY (`Tekija_idTekija`)
    REFERENCES `kirjasto`.`Tekija` (`idTekija`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Tekija_has_Teos_Teos1`
    FOREIGN KEY (`Teos_idTeos`)
    REFERENCES `kirjasto`.`Teos` (`idTeos`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `kirjasto`.`Hylly`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `kirjasto`.`Hylly` (
  `idHylly` INT NOT NULL AUTO_INCREMENT,
  `Tunnus` VARCHAR(10) NOT NULL DEFAULT 'A3',
  `Aihe` VARCHAR(45) NULL DEFAULT 'Romaanit',
  PRIMARY KEY (`idHylly`),
  UNIQUE INDEX `Tunnus_UNIQUE` (`Tunnus` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `kirjasto`.`Kirja`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `kirjasto`.`Kirja` (
  `idKirja` INT NOT NULL AUTO_INCREMENT,
  `Viivakoodi` VARCHAR(20) NOT NULL,
  `Teos_idTeos` INT NOT NULL,
  `Hylly_idHylly` INT NOT NULL,
  PRIMARY KEY (`idKirja`),
  UNIQUE INDEX `Viivakoodi_UNIQUE` (`Viivakoodi` ASC) VISIBLE,
  INDEX `fk_Kirja_Teos1_idx` (`Teos_idTeos` ASC) VISIBLE,
  INDEX `fk_Kirja_Hylly1_idx` (`Hylly_idHylly` ASC) VISIBLE,
  CONSTRAINT `fk_Kirja_Teos1`
    FOREIGN KEY (`Teos_idTeos`)
    REFERENCES `kirjasto`.`Teos` (`idTeos`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Kirja_Hylly1`
    FOREIGN KEY (`Hylly_idHylly`)
    REFERENCES `kirjasto`.`Hylly` (`idHylly`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `kirjasto`.`Asiakas`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `kirjasto`.`Asiakas` (
  `idAsiakas` INT NOT NULL AUTO_INCREMENT,
  `Kirjastokortti` VARCHAR(20) NOT NULL,
  `Etunimi` VARCHAR(45) NOT NULL,
  `Sukunimi` VARCHAR(45) NOT NULL,
  `Osoite` VARCHAR(100) NULL,
  `Sahkoposti` VARCHAR(100) NULL,
  PRIMARY KEY (`idAsiakas`),
  UNIQUE INDEX `Kirjastokortti_UNIQUE` (`Kirjastokortti` ASC) VISIBLE,
  UNIQUE INDEX `Sahkoposti_UNIQUE` (`Sahkoposti` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `kirjasto`.`Lainaus`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `kirjasto`.`Lainaus` (
  `idLainaus` INT NOT NULL AUTO_INCREMENT,
  `Kirja_idKirja` INT NOT NULL,
  `Asiakas_idAsiakas` INT NOT NULL,
  `Lainauspaiva` DATE NOT NULL,
  `Erapaiva` DATE NOT NULL,
  `Palautuspaiva` DATE NULL,
  PRIMARY KEY (`idLainaus`),
  INDEX `fk_Lainaus_Kirja1_idx` (`Kirja_idKirja` ASC) VISIBLE,
  INDEX `fk_Lainaus_Asiakas1_idx` (`Asiakas_idAsiakas` ASC) VISIBLE,
  CONSTRAINT `fk_Lainaus_Kirja1`
    FOREIGN KEY (`Kirja_idKirja`)
    REFERENCES `kirjasto`.`Kirja` (`idKirja`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Lainaus_Asiakas1`
    FOREIGN KEY (`Asiakas_idAsiakas`)
    REFERENCES `kirjasto`.`Asiakas` (`idAsiakas`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
