CREATE SCHEMA IF NOT EXISTS `oficinaDio` DEFAULT CHARACTER SET utf8 ;
USE `oficinaDio` ;

-- Table `oficinaDio`.`Cliente`
CREATE TABLE IF NOT EXISTS `oficinaDio`.`Cliente` (
  `idCliente` INT NOT NULL AUTO_INCREMENT,
  `Nome` VARCHAR(45) NOT NULL,
  `Endereço` VARCHAR(45) NOT NULL,
  `Zap` VARCHAR(11) NOT NULL,
  PRIMARY KEY (`idCliente`),
  UNIQUE INDEX `Zap_UNIQUE` (`Zap` ASC) VISIBLE);


-- Table `oficinaDio`.`Veículo`
CREATE TABLE IF NOT EXISTS `oficinaDio`.`Veículo` (
  `idVeículo` INT NOT NULL AUTO_INCREMENT,
  `Modelo` VARCHAR(45) NOT NULL,
  `Fabricante` VARCHAR(45) NOT NULL,
  `Ano` VARCHAR(45) NOT NULL,
  `Placa` VARCHAR(45) NOT NULL,
  `Cliente_idCliente` INT NOT NULL,
  PRIMARY KEY (`idVeículo`, `Cliente_idCliente`),
  INDEX `fk_Veículo_Cliente1_idx` (`Cliente_idCliente` ASC) VISIBLE,
  UNIQUE INDEX `Placa_UNIQUE` (`Placa` ASC) VISIBLE,
  CONSTRAINT `fk_Veículo_Cliente1`
    FOREIGN KEY (`Cliente_idCliente`)
    REFERENCES `oficinaDio`.`Cliente` (`idCliente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);


-- Table `oficinaDio`.`Mecânico`
CREATE TABLE IF NOT EXISTS `oficinaDio`.`Mecânico` (
  `idMecânico` INT NOT NULL AUTO_INCREMENT,
  `Nome` VARCHAR(45) NULL,
  PRIMARY KEY (`idMecânico`));


-- Table `oficinaDio`.`OS_total`
CREATE TABLE IF NOT EXISTS `oficinaDio`.`OS_total` (
  `idOrdem de Serviço` INT NOT NULL AUTO_INCREMENT,
  `Data início do serviço` DATE NOT NULL,
  `Data finalização do serviço` DATE NOT NULL,
  `Valor` VARCHAR(45) NULL,
  `Mecânico_has_Ordem de Serviço_Mecânico_idMecânico` INT NOT NULL,
  PRIMARY KEY (`idOrdem de Serviço`, `Mecânico_has_Ordem de Serviço_Mecânico_idMecânico`));


-- Table `oficinaDio`.`OS_Peças`
CREATE TABLE IF NOT EXISTS `oficinaDio`.`OS_Peças` (
  `idPeças` INT NOT NULL AUTO_INCREMENT,
  `Descrição` VARCHAR(45) NOT NULL,
  `Valor` FLOAT NOT NULL,
  PRIMARY KEY (`idPeças`));


-- Table `oficinaDio`.`OS_Serviços`
CREATE TABLE IF NOT EXISTS `oficinaDio`.`OS_Serviços` (
  `idServiço` INT NOT NULL AUTO_INCREMENT,
  `Descrição` VARCHAR(45) NOT NULL,
  `Valor` FLOAT NOT NULL,
  PRIMARY KEY (`idServiço`));


-- Table `oficinaDio`.`OS_total_has_OS_Serviços`
CREATE TABLE IF NOT EXISTS `oficinaDio`.`OS_total_has_OS_Serviços` (
  `OS_total_idOrdem de Serviço` INT NOT NULL AUTO_INCREMENT,
  `OS_total_Mecânico_has_Ordem de Serviço_Mecânico_idMecânico` INT NOT NULL,
  `OS_Serviços_idServiço` INT NOT NULL,
  PRIMARY KEY (`OS_total_idOrdem de Serviço`, `OS_total_Mecânico_has_Ordem de Serviço_Mecânico_idMecânico`, `OS_Serviços_idServiço`),
  INDEX `fk_OS_total_has_OS_Serviços_OS_Serviços1_idx` (`OS_Serviços_idServiço` ASC) VISIBLE,
  INDEX `fk_OS_total_has_OS_Serviços_OS_total1_idx` (`OS_total_idOrdem de Serviço` ASC, `OS_total_Mecânico_has_Ordem de Serviço_Mecânico_idMecânico` ASC) VISIBLE,
  CONSTRAINT `fk_OS_total_has_OS_Serviços_OS_total1`
    FOREIGN KEY (`OS_total_idOrdem de Serviço` , `OS_total_Mecânico_has_Ordem de Serviço_Mecânico_idMecânico`)
    REFERENCES `oficinaDio`.`OS_total` (`idOrdem de Serviço` , `Mecânico_has_Ordem de Serviço_Mecânico_idMecânico`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_OS_total_has_OS_Serviços_OS_Serviços1`
    FOREIGN KEY (`OS_Serviços_idServiço`)
    REFERENCES `oficinaDio`.`OS_Serviços` (`idServiço`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);


-- Table `oficinaDio`.`OS_total_has_OS_Peças`
CREATE TABLE IF NOT EXISTS `oficinaDio`.`OS_total_has_OS_Peças` (
  `OS_total_idOrdem de Serviço` INT NOT NULL AUTO_INCREMENT,
  `OS_total_Mecânico_has_Ordem de Serviço_Mecânico_idMecânico` INT NOT NULL,
  `OS_Peças_idPeças` INT NOT NULL,
  PRIMARY KEY (`OS_total_idOrdem de Serviço`, `OS_total_Mecânico_has_Ordem de Serviço_Mecânico_idMecânico`, `OS_Peças_idPeças`),
  INDEX `fk_OS_total_has_OS_Peças_OS_Peças1_idx` (`OS_Peças_idPeças` ASC) VISIBLE,
  INDEX `fk_OS_total_has_OS_Peças_OS_total1_idx` (`OS_total_idOrdem de Serviço` ASC, `OS_total_Mecânico_has_Ordem de Serviço_Mecânico_idMecânico` ASC) VISIBLE,
  CONSTRAINT `fk_OS_total_has_OS_Peças_OS_total1`
    FOREIGN KEY (`OS_total_idOrdem de Serviço` , `OS_total_Mecânico_has_Ordem de Serviço_Mecânico_idMecânico`)
    REFERENCES `oficinaDio`.`OS_total` (`idOrdem de Serviço` , `Mecânico_has_Ordem de Serviço_Mecânico_idMecânico`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_OS_total_has_OS_Peças_OS_Peças1`
    FOREIGN KEY (`OS_Peças_idPeças`)
    REFERENCES `oficinaDio`.`OS_Peças` (`idPeças`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);


-- Table `oficinaDio`.`OS_total_has_Veículo`
CREATE TABLE IF NOT EXISTS `oficinaDio`.`OS_total_has_Veículo` (
  `OS_total_idOrdem de Serviço` INT NOT NULL AUTO_INCREMENT,
  `OS_total_Mecânico_has_Ordem de Serviço_Mecânico_idMecânico` INT NOT NULL,
  `Veículo_idVeículo` INT NOT NULL,
  `Veículo_Cliente_idCliente` INT NOT NULL,
  PRIMARY KEY (`OS_total_idOrdem de Serviço`, `OS_total_Mecânico_has_Ordem de Serviço_Mecânico_idMecânico`, `Veículo_idVeículo`, `Veículo_Cliente_idCliente`),
  INDEX `fk_OS_total_has_Veículo_Veículo1_idx` (`Veículo_idVeículo` ASC, `Veículo_Cliente_idCliente` ASC) VISIBLE,
  INDEX `fk_OS_total_has_Veículo_OS_total1_idx` (`OS_total_idOrdem de Serviço` ASC, `OS_total_Mecânico_has_Ordem de Serviço_Mecânico_idMecânico` ASC) VISIBLE,
  CONSTRAINT `fk_OS_total_has_Veículo_OS_total1`
    FOREIGN KEY (`OS_total_idOrdem de Serviço` , `OS_total_Mecânico_has_Ordem de Serviço_Mecânico_idMecânico`)
    REFERENCES `oficinaDio`.`OS_total` (`idOrdem de Serviço` , `Mecânico_has_Ordem de Serviço_Mecânico_idMecânico`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_OS_total_has_Veículo_Veículo1`
    FOREIGN KEY (`Veículo_idVeículo` , `Veículo_Cliente_idCliente`)
    REFERENCES `oficinaDio`.`Veículo` (`idVeículo` , `Cliente_idCliente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);


-- Table `oficinaDio`.`OS_total_has_Mecânico`
CREATE TABLE IF NOT EXISTS `oficinaDio`.`OS_total_has_Mecânico` (
  `OS_total_idOrdem de Serviço` INT NOT NULL AUTO_INCREMENT,
  `Mecânico_idMecânico` INT NOT NULL,
  PRIMARY KEY (`OS_total_idOrdem de Serviço`, `Mecânico_idMecânico`),
  INDEX `fk_OS_total_has_Mecânico_Mecânico1_idx` (`Mecânico_idMecânico` ASC) VISIBLE,
  INDEX `fk_OS_total_has_Mecânico_OS_total1_idx` (`OS_total_idOrdem de Serviço` ASC) VISIBLE,
  CONSTRAINT `fk_OS_total_has_Mecânico_OS_total1`
    FOREIGN KEY (`OS_total_idOrdem de Serviço`)
    REFERENCES `oficinaDio`.`OS_total` (`idOrdem de Serviço`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_OS_total_has_Mecânico_Mecânico1`
    FOREIGN KEY (`Mecânico_idMecânico`)
    REFERENCES `oficinaDio`.`Mecânico` (`idMecânico`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);


-- inserções
	insert into Cliente(Nome, Endereço, Zap)
values('Maria Creuza', 'Rua dos Limoeiros, 250', '11987654321'),
	  ('João Creison', 'Rua dos Tomates', '912345678'),
	  ('Mário Tavares', 'Avenida dos Ameixas', '11945678912'),
      ('Elisa Alves', 'Avenida dos Anjos', '11932145687'),
      ('Santos Pinto', 'Avenida dos Anjos', '11974185236'),
      ('Bruna Sueli', 'Avenida Tatu Bola', '963852741'),
      ('Carla Alves', 'Rua Chile', '936258147'),
      ('Beatriz Nogueira', 'Rua Vedetes', '945632871');
select * from Cliente;


insert into Veículo(Modelo, Fabricante, Ano, Placa, Cliente_idCliente)
	values('Clio', 'Renault', '2015', 'abc123', 1),
		  ('Gol', 'Volks', '2020', 'def456', 2),
          ('Fox', 'Volks', '2012', 'ghi789', 2),
          ('Palio', 'Fiat', '2014', 'jkl321', 3),
          ('Fusca', 'Volks', '1980', 'mno654', 4),
          ('Ka', 'Ford', '2014', 'pqr987', 2);
select * from Veículo;


insert into Mecânico(Nome)
	values('José Carlos'),
		  ('Maria Tereza'),
          ('Roberto Carlos'),
          ('Mario Sales'),
          ('Carlitos Nogueira');
select * from Mecânico;


insert into OS_total(`Data início do serviço`, `Data finalização do serviço`, Valor, `Mecânico_has_Ordem de Serviço_Mecânico_idMecânico`)
	Values('2025-01-25', '2025-01-28', 2400.00, 1),
		  ('2025-02-02', '2025-02-04', 1000.00, 2),
          ('2025-02-03', '2025-02-05', 305.00, 3),
          ('2025-02-14', '2025-02-16', 490.00, 2),
          ('2025-02-18', '2025-02-21', 320.00, 1),
          ('2025-02-20', '2025-02-24', 620.00, 1);
select * from OS_total;


insert into OS_Peças(Descrição, Valor)
	values('Kit amortecedor', 2000.00),
		  ('Kit correia dentada', 400.00),
          ('Jogo de velas', 185.00),
          ('Jogo pastilhas', 250.00),
          ('Óleo de freio', 80.00),
          ('Kit coxim', 320.00);
select * from OS_Peças;


insert into OS_Serviços(Descrição, Valor)
	values('Troca amortecedor', 400.00),
		  ('Troca kit correia dentada', 600.00),
          ('Troca jogo de velas', 120.00),
          ('Limpeza dos filtros', 80.00),
          ('Troca das pastilhas de freio', 240.00),
          ('Sangria dos freios', 180.00),
          ('Troca dos coxim', 300.00);
select * from OS_Serviços;


insert into OS_total_has_Mecânico(Mecânico_idMecânico)
	values(1),
		  (2),
          (3),
          (2),
          (1),
          (1);
select * from OS_total_has_Mecânico;


insert into OS_total_has_Veículo(`OS_total_Mecânico_has_Ordem de Serviço_Mecânico_idMecânico`, Veículo_idVeículo, Veículo_Cliente_idCliente)
	values(1, 1, 1),
		  (2, 2, 2),
          (3, 3, 2),
          (2, 4, 3),
          (1, 5, 4),
          (1, 6, 2);
select * from OS_total_has_Veículo;


insert into OS_total_has_OS_Serviços(`OS_total_Mecânico_has_Ordem de Serviço_Mecânico_idMecânico`, OS_Serviços_idServiço)
	values(1, 1),
	      (2, 2),
          (3, 3),
          (2, 4),
          (1, 5),
          (1, 6);
 select * from OS_total_has_OS_Serviços;   


insert into OS_total_has_OS_Peças(`OS_total_Mecânico_has_Ordem de Serviço_Mecânico_idMecânico`, OS_Peças_idPeças)
	values(1, 1),
		  (2, 2),
          (3, 3),
          (2, 4),
          (1, 5),
          (1, 6);
select * from OS_total_has_OS_Peças;


-- queries
select count(*) Nome from Mecânico as m, OS_total as o
	where m.idMecânico = o.`Mecânico_has_Ordem de Serviço_Mecânico_idMecânico`;


select Nome, sum(Valor) from Mecânico as m, OS_total as o
	where m.idMecânico = o.`Mecânico_has_Ordem de Serviço_Mecânico_idMecânico`
    group by Nome;


select Nome from Mecânico as m, OS_total as o
	where m.idMecânico = o.`Mecânico_has_Ordem de Serviço_Mecânico_idMecânico` and `Data início do serviço` > '2025-02-01' and `Data finalização do serviço` < '2025-02-19'
    group by Nome;


select Nome from Mecânico as m, OS_total as o
	where m.idMecânico = o.`Mecânico_has_Ordem de Serviço_Mecânico_idMecânico` and `Data início do serviço` between '2025-02-02' and '2025-02-18'
    group by Nome;


select Nome from Mecânico as m, OS_total as o
	where m.idMecânico = o.`Mecânico_has_Ordem de Serviço_Mecânico_idMecânico` and o.`Data finalização do serviço` between '2025-02-02' and '2025-02-18'
    group by Nome;
    

select Nome, sum(o.Valor) from Cliente as c
	join OS_total_has_Veículo as v on c.idCliente = v.Veículo_Cliente_idCliente
    join OS_total as o on o.`Mecânico_has_Ordem de Serviço_Mecânico_idMecânico` = v.`OS_total_Mecânico_has_Ordem de Serviço_Mecânico_idMecânico`
    group by Nome;



select * from Cliente;
select * from Veículo;
select * from Mecânico;
select * from OS_total;
select * from OS_Peças;
select * from OS_Serviços;
select * from OS_total_has_Mecânico;
select * from OS_total_has_Veículo;
select * from OS_total_has_OS_Serviços;   
select * from OS_total_has_OS_Peças;





