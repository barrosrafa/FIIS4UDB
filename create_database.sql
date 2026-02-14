-- Configuração de linguagem e cultura (Simulado via comentários/configurações de sessão se necessário)
-- No MySQL, o idioma de mensagens e collation definem a cultura.
SET NAMES 'utf8mb4';
SET lc_time_names = 'pt_BR';

-- Criação do Banco de Dados
CREATE DATABASE IF NOT EXISTS FIIS4UDB
CHARACTER SET utf8mb4
COLLATE utf8mb4_portuguese_ci;

USE FIIS4UDB;

-- 1. Tabela de Setores (Normalização 3FN)
CREATE TABLE IF NOT EXISTS Setores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- 2. Tabela Principal de Fundos
CREATE TABLE IF NOT EXISTS Fundos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ticker CHAR(10) NOT NULL UNIQUE,
    setor_id INT,
    quantidade_ativos INT NOT NULL DEFAULT 0,
    num_cotistas INT NOT NULL DEFAULT 0,
    CONSTRAINT fk_fundo_setor FOREIGN KEY (setor_id) REFERENCES Setores(id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- 3. Tabela de Indicadores Financeiros
CREATE TABLE IF NOT EXISTS IndicadoresFinanceiros (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fundo_id INT NOT NULL,
    preco_atual DECIMAL(15,2) DEFAULT 0.00,
    liquidez_diaria DECIMAL(15,2) DEFAULT 0.00,
    p_vp DECIMAL(10,2) DEFAULT NULL,
    vpa DECIMAL(15,2) DEFAULT NULL,
    patrimonio_liquido DECIMAL(25,2) DEFAULT 0.00,
    volatilidade DECIMAL(10,2) DEFAULT NULL,
    CONSTRAINT fk_indicador_fundo FOREIGN KEY (fundo_id) REFERENCES Fundos(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 4. Tabela de Dividendos
CREATE TABLE IF NOT EXISTS Dividendos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fundo_id INT NOT NULL,
    ultimo_dividendo DECIMAL(15,2) DEFAULT 0.00,
    dividend_yield DECIMAL(10,2) DEFAULT 0.00,
    dy_ano DECIMAL(10,2) DEFAULT 0.00,
    dy_12m_media DECIMAL(10,2) DEFAULT 0.00,
    CONSTRAINT fk_dividendo_fundo FOREIGN KEY (fundo_id) REFERENCES Fundos(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 5. Tabela de Rentabilidades
CREATE TABLE IF NOT EXISTS Rentabilidades (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fundo_id INT NOT NULL,
    variacao_preco DECIMAL(10,2) DEFAULT 0.00,
    rentabilidade_periodo DECIMAL(10,2) DEFAULT 0.00,
    rentabilidade_acumulada DECIMAL(10,2) DEFAULT NULL,
    CONSTRAINT fk_rentabilidade_fundo FOREIGN KEY (fundo_id) REFERENCES Fundos(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 6. Tabela de Taxas
CREATE TABLE IF NOT EXISTS Taxas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fundo_id INT NOT NULL,
    taxa_gestao VARCHAR(255) DEFAULT 'N/A',
    taxa_performance VARCHAR(255) DEFAULT 'N/A',
    taxa_administracao VARCHAR(255) DEFAULT 'N/A',
    CONSTRAINT fk_taxa_fundo FOREIGN KEY (fundo_id) REFERENCES Fundos(id) ON DELETE CASCADE
) ENGINE=InnoDB;
