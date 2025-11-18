CREATE DATABASE IF NOT EXISTS rh_plataforma
CHARACTER SET utf8mb4
COLLATE utf8mb4_0900_ai_ci;

USE rh_plataforma;

CREATE TABLE usuarios (
  id int NOT NULL AUTO_INCREMENT,
  nome varchar(100) DEFAULT NULL,
  email varchar(100) DEFAULT NULL,
  senha varchar(100) DEFAULT NULL,
  idade int DEFAULT NULL,
  sexo varchar(20) DEFAULT NULL,
  cargo varchar(100) DEFAULT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE perfil (
  id int NOT NULL AUTO_INCREMENT,
  descricao text,
  PRIMARY KEY (id)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE metas (
  id int NOT NULL AUTO_INCREMENT,
  usuario_id int DEFAULT NULL,
  descricao text,
  data date DEFAULT NULL,
  status varchar(100) DEFAULT NULL,
  PRIMARY KEY (id),
  KEY usuario_id (usuario_id),
  CONSTRAINT metas_ibfk_1 FOREIGN KEY (usuario_id) REFERENCES usuarios (id) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE eventos (
  id int NOT NULL AUTO_INCREMENT,
  titulo varchar(255) NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE calendario (
  id int NOT NULL AUTO_INCREMENT,
  titulo varchar(255) NOT NULL,
  data date NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE avisos (
  id int NOT NULL AUTO_INCREMENT,
  usuario_id int DEFAULT NULL,
  descricao text,
  PRIMARY KEY (id),
  KEY usuario_id (usuario_id),
  CONSTRAINT avisos_ibfk_1 FOREIGN KEY (usuario_id) REFERENCES usuarios (id)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
