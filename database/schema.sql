-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8 ;
USE `mydb` ;

-- -----------------------------------------------------
-- Table `mydb`.`Clientes`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Clientes` (
  `idCliente` INT NOT NULL,
  `nome` VARCHAR(50) NULL,
  `telefone` VARCHAR(11) NULL,
  `email` VARCHAR(50) NULL,
  `observacao` VARCHAR(45) NULL,
  PRIMARY KEY (`idCliente`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Equipamentos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Equipamentos` (
  `idEquipamentos` INT NOT NULL,
  `idCliente` INT NOT NULL,
  `tipo` ENUM('celular', 'notebook', 'impressora') CHARACTER SET 'utf8' NOT NULL,
  `marca` VARCHAR(45) NULL,
  `modelo` VARCHAR(45) NULL,
  `numero_serie` VARCHAR(45) NULL,
  PRIMARY KEY (`idEquipamentos`),
  INDEX `fk_equipamento_cliente_idx` (`idCliente` ASC) VISIBLE,
  CONSTRAINT `fk_equipamento_cliente`
    FOREIGN KEY (`idCliente`)
    REFERENCES `mydb`.`Clientes` (`idCliente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Usuarios`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Usuarios` (
  `idUsuario` INT NOT NULL,
  `nome` VARCHAR(45) NULL,
  `login` VARCHAR(30) NULL,
  `senha_hash` VARCHAR(255) NULL,
  `ativo` TINYINT NULL,
  `Usuarioscol` VARCHAR(45) NULL,
  PRIMARY KEY (`idUsuario`),
  UNIQUE INDEX `login_UNIQUE` (`login` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`OrdemServico`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`OrdemServico` (
  `idOrdemServico` INT NOT NULL,
  `idCliente` INT NOT NULL,
  `idEquipamento` INT NOT NULL,
  `defeito_relatado` VARCHAR(255) NULL,
  `acessorios` VARCHAR(255) NULL,
  `status` ENUM('pendente', 'concluido', 'cancelado') NULL,
  `data_entrada` DATETIME NULL,
  `data_finalizacao` DATETIME NULL,
  `aberta_por` INT NOT NULL,
  PRIMARY KEY (`idOrdemServico`),
  INDEX `fk_os_cliente_idx` (`idCliente` ASC) VISIBLE,
  INDEX `fk_os_equipamento_idx` (`idEquipamento` ASC) VISIBLE,
  INDEX `fk_os_usuario_idx` (`aberta_por` ASC) VISIBLE,
  CONSTRAINT `fk_os_cliente`
    FOREIGN KEY (`idCliente`)
    REFERENCES `mydb`.`Clientes` (`idCliente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_os_equipamento`
    FOREIGN KEY (`idEquipamento`)
    REFERENCES `mydb`.`Equipamentos` (`idEquipamentos`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_os_usuario`
    FOREIGN KEY (`aberta_por`)
    REFERENCES `mydb`.`Usuarios` (`idUsuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`OS_Pecas`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`OS_Pecas` (
  `idOS_Pecas` INT NOT NULL,
  `idOrdemServico` INT NOT NULL,
  `descricao` VARCHAR(50) NULL,
  `quantidade` SMALLINT NULL,
  `valor_unitario` DECIMAL(10,2) NULL,
  PRIMARY KEY (`idOS_Pecas`),
  INDEX `fk_pecas_ordemservico_idx` (`idOrdemServico` ASC) VISIBLE,
  CONSTRAINT `fk_pecas_ordemservico`
    FOREIGN KEY (`idOrdemServico`)
    REFERENCES `mydb`.`OrdemServico` (`idOrdemServico`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`OS_Historico_Status`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`OS_Historico_Status` (
  `idOS_Historico_Status` INT NOT NULL,
  `idOrdemServico` INT NOT NULL,
  `status_anterior` ENUM('recebido', 'em_diagnostico', 'aguardando_aprovacao', 'aguardando_peca', 'em_reparo', 'finalizado') NULL,
  `status_novo` ENUM('recebido', 'em_diagnostico', 'aguardando_aprovacao', 'aguardando_peca', 'em_reparo', 'finalizado') NULL,
  `idUsuario` INT NOT NULL,
  `observacao` VARCHAR(45) NULL,
  `registrado_em` DATETIME NULL,
  PRIMARY KEY (`idOS_Historico_Status`),
  INDEX `fk_historico_usuario_idx` (`idUsuario` ASC) VISIBLE,
  INDEX `fk_historico_os_idx` (`idOrdemServico` ASC) VISIBLE,
  CONSTRAINT `fk_historico_usuario`
    FOREIGN KEY (`idUsuario`)
    REFERENCES `mydb`.`Usuarios` (`idUsuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_historico_os`
    FOREIGN KEY (`idOrdemServico`)
    REFERENCES `mydb`.`OrdemServico` (`idOrdemServico`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Orcamento`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Orcamento` (
  `idOrcamento` INT NOT NULL,
  `idOS` INT NOT NULL,
  `descricao` VARCHAR(45) NULL,
  `valor_mao_obra` DECIMAL(10,2) NULL,
  `valor_pecas` DECIMAL(10,2) NULL,
  `situacao` ENUM('pendente', 'aprovado', 'recusado') NULL,
  `canal_resposta` ENUM('whatsapp', 'email') NULL,
  `respondido_em` DATETIME NULL,
  `aberto_por` INT NOT NULL,
  PRIMARY KEY (`idOrcamento`),
  INDEX `fk_orcamento_os_idx` (`idOS` ASC) VISIBLE,
  INDEX `fk_orcamento_usuario_idx` (`aberto_por` ASC) VISIBLE,
  CONSTRAINT `fk_orcamento_os`
    FOREIGN KEY (`idOS`)
    REFERENCES `mydb`.`OrdemServico` (`idOrdemServico`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_orcamento_usuario`
    FOREIGN KEY (`aberto_por`)
    REFERENCES `mydb`.`Usuarios` (`idUsuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
