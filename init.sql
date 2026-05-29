CREATE TABLE IF NOT EXISTS `jatekosok` (
  `ID`          INT          NOT NULL AUTO_INCREMENT,
  `Nev`         VARCHAR(24)  NOT NULL,
  `Jelszo`      VARCHAR(64)  NOT NULL DEFAULT '',
  `Szint`       INT          NOT NULL DEFAULT 1,
  `Adminszint`  INT          NOT NULL DEFAULT 0,
  `Kickek`      INT          NOT NULL DEFAULT 0,
  `Penz`        INT          NOT NULL DEFAULT 5000,
  `AJ`          INT          NOT NULL DEFAULT 0,
  `RemainTime`  INT          NOT NULL DEFAULT 0,
  `AJk`         INT          NOT NULL DEFAULT 0,
  `XP`          INT          NOT NULL DEFAULT 0,
  `Banned`      TINYINT      NOT NULL DEFAULT 0,
  `IP`          VARCHAR(20)  NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `banlist` (
  `ID`    INT          NOT NULL AUTO_INCREMENT,
  `Nev`   VARCHAR(24)  NOT NULL,
  `ANev`  VARCHAR(24)  NOT NULL DEFAULT '',
  `Indok` VARCHAR(128) NOT NULL DEFAULT '',
  `IP`    VARCHAR(20)  NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `jarmuvek` (
  `ID`      INT          NOT NULL AUTO_INCREMENT,
  `modelid` INT          NOT NULL DEFAULT 400,
  `vx`      FLOAT        NOT NULL DEFAULT 0,
  `vy`      FLOAT        NOT NULL DEFAULT 0,
  `vz`      FLOAT        NOT NULL DEFAULT 0,
  `va`      FLOAT        NOT NULL DEFAULT 0,
  `vcolor1` INT          NOT NULL DEFAULT 1,
  `vcolor2` INT          NOT NULL DEFAULT 1,
  `tulaj`   VARCHAR(40)  NOT NULL DEFAULT 'Senki',
  `rszam`   VARCHAR(8)   NOT NULL DEFAULT '',
  `csapat`  VARCHAR(40)  NOT NULL DEFAULT 'Senki',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `zenek` (
  `ID`  INT           NOT NULL AUTO_INCREMENT,
  `cim` VARCHAR(300)  NOT NULL DEFAULT '',
  `url` VARCHAR(1000) NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `server` (
  `ID`     INT         NOT NULL AUTO_INCREMENT,
  `Nev`    VARCHAR(30) NOT NULL DEFAULT 'SDM Szerver',
  `Verzio` VARCHAR(10) NOT NULL DEFAULT '1.0',
  `Jelszo` VARCHAR(30) NOT NULL DEFAULT '',
  `Oldal`  VARCHAR(30) NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO `server` (`ID`, `Nev`, `Verzio`) VALUES (1, 'SDM Szerver', '1.0');

CREATE TABLE IF NOT EXISTS `hazak` (
  `ID`         INT         NOT NULL AUTO_INCREMENT,
  `InteriorID` INT         NOT NULL DEFAULT 0,
  `HazID`      INT         NOT NULL DEFAULT 0,
  `Tulaj`      VARCHAR(40) NOT NULL DEFAULT 'Senki',
  `pX`         FLOAT       NOT NULL DEFAULT 0,
  `pY`         FLOAT       NOT NULL DEFAULT 0,
  `pZ`         FLOAT       NOT NULL DEFAULT 0,
  `beX`        FLOAT       NOT NULL DEFAULT 0,
  `beY`        FLOAT       NOT NULL DEFAULT 0,
  `beZ`        FLOAT       NOT NULL DEFAULT 0,
  `Ar`         INT         NOT NULL DEFAULT 0,
  `Status`     INT         NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
