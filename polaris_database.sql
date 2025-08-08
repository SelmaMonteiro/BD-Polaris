-- Banco de Dados Polaris - Aplicativo de Monitoramento para Neurodivergentes
-- Desenvolvido por: Yasmin Gonçalves, Clara Nogueira, Enzo Matos, Gabryel Anjos, Selma Monteiro
-- ETEC Zona Leste - Técnico em Desenvolvimento de Sistemas

-- Criação do banco de dados
CREATE DATABASE IF NOT EXISTS Polaris;
USE Polaris;

-- Tabela de Usuários
CREATE TABLE IF NOT EXISTS Usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    data_nascimento DATE,
    genero ENUM('Masculino', 'Feminino', 'Não-binário', 'Prefiro não informar'),
    telefone VARCHAR(20),
    foto_perfil LONGBLOB,
    data_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    ultimo_acesso DATETIME,
    status ENUM('Ativo', 'Inativo', 'Bloqueado') DEFAULT 'Ativo',
    preferencias_interface JSON,
    token_recuperacao VARCHAR(100),
    validade_token DATETIME,
    INDEX idx_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Perfis de Neurodivergência
CREATE TABLE IF NOT EXISTS Perfis_Neurodivergencia (
    id_perfil INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    tipo_neurodivergencia ENUM('TEA', 'TDAH', 'TAB', 'TB-I', 'TB-II', 'Outro') NOT NULL,
    descricao_outro VARCHAR(100),
    data_diagnostico DATE,
    nivel_suporte ENUM('Nível 1', 'Nível 2', 'Nível 3'),
    observacoes TEXT,
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE,
    UNIQUE KEY unique_usuario_tipo (id_usuario, tipo_neurodivergencia)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Profissionais de Saúde
CREATE TABLE IF NOT EXISTS Profissionais_Saude (
    id_profissional INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    especialidade VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    telefone VARCHAR(20),
    endereco VARCHAR(255),
    notas TEXT,
    data_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Relacionamento entre Usuários e Profissionais
CREATE TABLE IF NOT EXISTS Usuario_Profissional (
    id_usuario INT NOT NULL,
    id_profissional INT NOT NULL,
    data_inicio DATE NOT NULL,
    data_fim DATE,
    autorizacao_compartilhamento BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (id_usuario, id_profissional),
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE,
    FOREIGN KEY (id_profissional) REFERENCES Profissionais_Saude(id_profissional) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Registros de Humor
CREATE TABLE IF NOT EXISTS Registros_Humor (
    id_registro INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    data_hora DATETIME NOT NULL,
    nivel_humor INT NOT NULL CHECK (nivel_humor BETWEEN 1 AND 10),
    descricao_humor ENUM('Muito triste', 'Triste', 'Um pouco triste', 'Neutro', 'Um pouco feliz', 'Feliz', 'Muito feliz') NOT NULL,
    intensidade INT CHECK (intensidade BETWEEN 1 AND 5),
    fatores JSON,
    observacoes TEXT,
    localizacao VARCHAR(100),
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE,
    INDEX idx_usuario_data (id_usuario, data_hora)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Registros de Sono
CREATE TABLE IF NOT EXISTS Registros_Sono (
    id_registro INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    data_inicio DATETIME NOT NULL,
    data_fim DATETIME NOT NULL,
    duracao_total INT GENERATED ALWAYS AS (TIMESTAMPDIFF(MINUTE, data_inicio, data_fim)) STORED,
    qualidade_sono INT CHECK (qualidade_sono BETWEEN 1 AND 5),
    interrupcoes INT DEFAULT 0,
    uso_medicacao BOOLEAN DEFAULT FALSE,
    observacoes TEXT,
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE,
    INDEX idx_usuario_data (id_usuario, data_inicio)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Medicamentos
CREATE TABLE IF NOT EXISTS Medicamentos (
    id_medicamento INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    dosagem VARCHAR(50) NOT NULL,
    unidade_dosagem VARCHAR(20) NOT NULL,
    forma ENUM('Comprimido', 'Cápsula', 'Líquido', 'Injeção', 'Adesivo', 'Outro') NOT NULL,
    instrucoes TEXT,
    data_inicio DATE NOT NULL,
    data_fim DATE,
    id_profissional INT,
    efeitos_colaterais TEXT,
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE,
    FOREIGN KEY (id_profissional) REFERENCES Profissionais_Saude(id_profissional) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Registros de Medicação
CREATE TABLE IF NOT EXISTS Registros_Medicacao (
    id_registro INT AUTO_INCREMENT PRIMARY KEY,
    id_medicamento INT NOT NULL,
    id_usuario INT NOT NULL,
    data_hora_prevista DATETIME NOT NULL,
    data_hora_tomada DATETIME,
    status ENUM('Pendente', 'Tomado', 'Pulado', 'Atrasado') DEFAULT 'Pendente',
    observacoes TEXT,
    FOREIGN KEY (id_medicamento) REFERENCES Medicamentos(id_medicamento) ON DELETE CASCADE,
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE,
    INDEX idx_usuario_data (id_usuario, data_hora_prevista)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Rotinas
CREATE TABLE IF NOT EXISTS Rotinas (
    id_rotina INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    horario TIME NOT NULL,
    dias_semana SET('Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sab', 'Dom') NOT NULL,
    duracao_estimada INT, -- em minutos
    prioridade ENUM('Baixa', 'Média', 'Alta') DEFAULT 'Média',
    categoria VARCHAR(50),
    status ENUM('Ativa', 'Inativa') DEFAULT 'Ativa',
    data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    data_modificacao DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE,
    INDEX idx_usuario_status (id_usuario, status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Registros de Rotina
CREATE TABLE IF NOT EXISTS Registros_Rotina (
    id_registro INT AUTO_INCREMENT PRIMARY KEY,
    id_rotina INT NOT NULL,
    id_usuario INT NOT NULL,
    data_prevista DATETIME NOT NULL,
    data_realizada DATETIME,
    status ENUM('Pendente', 'Concluída', 'Parcial', 'Não realizada') DEFAULT 'Pendente',
    observacoes TEXT,
    FOREIGN KEY (id_rotina) REFERENCES Rotinas(id_rotina) ON DELETE CASCADE,
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE,
    INDEX idx_usuario_data (id_usuario, data_prevista)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Gatilhos
CREATE TABLE IF NOT EXISTS Gatilhos (
    id_gatilho INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    categoria ENUM('Social', 'Sensorial', 'Emocional', 'Físico', 'Ambiental', 'Outro') NOT NULL,
    nivel_impacto INT CHECK (nivel_impacto BETWEEN 1 AND 5),
    data_identificacao DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Ocorrências de Gatilhos
CREATE TABLE IF NOT EXISTS Ocorrencias_Gatilho (
    id_ocorrencia INT AUTO_INCREMENT PRIMARY KEY,
    id_gatilho INT NOT NULL,
    id_usuario INT NOT NULL,
    data_hora DATETIME NOT NULL,
    intensidade INT CHECK (intensidade BETWEEN 1 AND 5),
    duracao INT, -- em minutos
    local VARCHAR(100),
    observacoes TEXT,
    estrategias_utilizadas TEXT,
    eficacia_estrategias INT CHECK (eficacia_estrategias BETWEEN 1 AND 5),
    FOREIGN KEY (id_gatilho) REFERENCES Gatilhos(id_gatilho) ON DELETE CASCADE,
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE,
    INDEX idx_usuario_data (id_usuario, data_hora)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Estratégias de Enfrentamento
CREATE TABLE IF NOT EXISTS Estrategias_Enfrentamento (
    id_estrategia INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    categoria VARCHAR(50),
    eficacia_media DECIMAL(3,2) DEFAULT 0.00,
    data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Relacionamento entre Gatilhos e Estratégias
CREATE TABLE IF NOT EXISTS Gatilho_Estrategia (
    id_gatilho INT NOT NULL,
    id_estrategia INT NOT NULL,
    eficacia INT CHECK (eficacia BETWEEN 1 AND 5),
    observacoes TEXT,
    PRIMARY KEY (id_gatilho, id_estrategia),
    FOREIGN KEY (id_gatilho) REFERENCES Gatilhos(id_gatilho) ON DELETE CASCADE,
    FOREIGN KEY (id_estrategia) REFERENCES Estrategias_Enfrentamento(id_estrategia) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Metas
CREATE TABLE IF NOT EXISTS Metas (
    id_meta INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    titulo VARCHAR(100) NOT NULL,
    descricao TEXT,
    categoria VARCHAR(50),
    data_inicio DATE NOT NULL,
    data_fim DATE,
    status ENUM('Não iniciada', 'Em andamento', 'Concluída', 'Cancelada') DEFAULT 'Não iniciada',
    progresso INT DEFAULT 0 CHECK (progresso BETWEEN 0 AND 100),
    prioridade ENUM('Baixa', 'Média', 'Alta') DEFAULT 'Média',
    recorrente BOOLEAN DEFAULT FALSE,
    frequencia VARCHAR(50),
    observacoes TEXT,
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE,
    INDEX idx_usuario_status (id_usuario, status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Atividade Física
CREATE TABLE IF NOT EXISTS Atividade_Fisica (
    id_atividade INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    data_hora_inicio DATETIME NOT NULL,
    data_hora_fim DATETIME NOT NULL,
    duracao INT GENERATED ALWAYS AS (TIMESTAMPDIFF(MINUTE, data_hora_inicio, data_hora_fim)) STORED,
    intensidade ENUM('Leve', 'Moderada', 'Intensa') NOT NULL,
    calorias_estimadas INT,
    humor_antes INT CHECK (humor_antes BETWEEN 1 AND 10),
    humor_depois INT CHECK (humor_depois BETWEEN 1 AND 10),
    observacoes TEXT,
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE,
    INDEX idx_usuario_data (id_usuario, data_hora_inicio)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Tempo de Tela
CREATE TABLE IF NOT EXISTS Tempo_Tela (
    id_registro INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    data DATE NOT NULL,
    tempo_total INT NOT NULL, -- em minutos
    categoria_app VARCHAR(50),
    impacto_percebido ENUM('Muito negativo', 'Negativo', 'Neutro', 'Positivo', 'Muito positivo'),
    observacoes TEXT,
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE,
    UNIQUE KEY unique_usuario_data_categoria (id_usuario, data, categoria_app)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Relatórios
CREATE TABLE IF NOT EXISTS Relatorios (
    id_relatorio INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    tipo ENUM('Diário', 'Semanal', 'Mensal', 'Personalizado') NOT NULL,
    data_inicio DATE NOT NULL,
    data_fim DATE NOT NULL,
    conteudo JSON NOT NULL,
    data_geracao DATETIME DEFAULT CURRENT_TIMESTAMP,
    categorias_incluidas SET('Humor', 'Sono', 'Medicação', 'Rotinas', 'Gatilhos', 'Atividade física', 'Tempo de tela'),
    formato_arquivo ENUM('PDF', 'JSON', 'CSV', 'HTML') DEFAULT 'PDF',
    tamanho_arquivo INT,
    hash_verificacao VARCHAR(64),
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE,
    INDEX idx_usuario_data (id_usuario, data_geracao)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Compartilhamento de Relatórios
CREATE TABLE IF NOT EXISTS Compartilhamento_Relatorio (
    id_compartilhamento INT AUTO_INCREMENT PRIMARY KEY,
    id_relatorio INT NOT NULL,
    id_usuario INT NOT NULL,
    id_profissional INT NOT NULL,
    data_compartilhamento DATETIME DEFAULT CURRENT_TIMESTAMP,
    metodo ENUM('Email', 'Link temporário', 'PDF') NOT NULL,
    link_acesso VARCHAR(255),
    validade_link DATETIME,
    status_visualizacao ENUM('Não visualizado', 'Visualizado') DEFAULT 'Não visualizado',
    data_visualizacao DATETIME,
    mensagem TEXT,
    FOREIGN KEY (id_relatorio) REFERENCES Relatorios(id_relatorio) ON DELETE CASCADE,
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE,
    FOREIGN KEY (id_profissional) REFERENCES Profissionais_Saude(id_profissional) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Criação de índices adicionais para otimização
CREATE INDEX idx_medicamentos_usuario ON Medicamentos(id_usuario);
CREATE INDEX idx_rotinas_usuario_dias ON Rotinas(id_usuario, dias_semana);
CREATE INDEX idx_gatilhos_usuario_categoria ON Gatilhos(id_usuario, categoria);
CREATE INDEX idx_metas_usuario_datas ON Metas(id_usuario, data_inicio, data_fim);
CREATE INDEX idx_relatorios_tipo_datas ON Relatorios(tipo, data_inicio, data_fim);

-- Inserção de dados de exemplo
-- Usuários
INSERT INTO Usuarios (nome, email, senha, data_nascimento, genero, telefone, data_cadastro, ultimo_acesso, status, preferencias_interface)
VALUES 
('Ana Silva', 'ana.silva@email.com', SHA2('senha123', 256), '1995-05-15', 'Feminino', '(11) 98765-4321', NOW(), NOW(), 'Ativo', '{"tema": "escuro", "tamanho_fonte": "medio", "alto_contraste": true}'),
('Carlos Oliveira', 'carlos.oliveira@email.com', SHA2('senha456', 256), '1990-10-20', 'Masculino', '(11) 91234-5678', NOW(), NOW(), 'Ativo', '{"tema": "claro", "tamanho_fonte": "grande", "alto_contraste": false}'),
('Juliana Santos', 'juliana.santos@email.com', SHA2('senha789', 256), '1998-03-25', 'Feminino', '(11) 99876-5432', NOW(), NOW(), 'Ativo', '{"tema": "sistema", "tamanho_fonte": "pequeno", "alto_contraste": true}');

-- Perfis de Neurodivergência
INSERT INTO Perfis_Neurodivergencia (id_usuario, tipo_neurodivergencia, data_diagnostico, nivel_suporte, observacoes)
VALUES 
(1, 'TEA', '2018-07-10', 'Nível 1', 'Sensibilidade a sons altos e luzes fortes.'),
(2, 'TDAH', '2015-03-22', NULL, 'Dificuldade de concentração em ambientes com muitos estímulos.'),
(3, 'TAB', '2019-11-05', NULL, 'Episódios de alteração de humor com duração média de 2 semanas.');

-- Profissionais de Saúde
INSERT INTO Profissionais_Saude (nome, especialidade, email, telefone, endereco)
VALUES 
('Dra. Ana Ferreira', 'Psicóloga', 'ana.ferreira@clinica.com', '(11) 3456-7890', 'Av. Paulista, 1000, São Paulo - SP'),
('Dr. Carlos Mendes', 'Psiquiatra', 'carlos.mendes@hospital.com', '(11) 3456-7891', 'Rua Augusta, 500, São Paulo - SP');

-- Relacionamento entre Usuários e Profissionais
INSERT INTO Usuario_Profissional (id_usuario, id_profissional, data_inicio, autorizacao_compartilhamento)
VALUES 
(1, 1, '2020-01-15', TRUE),
(2, 2, '2019-05-20', TRUE),
(3, 1, '2021-03-10', TRUE),
(3, 2, '2021-03-15', TRUE);

-- Medicamentos
INSERT INTO Medicamentos (id_usuario, nome, dosagem, unidade_dosagem, forma, instrucoes, data_inicio, id_profissional)
VALUES 
(2, 'Ritalina', '10', 'mg', 'Comprimido', 'Tomar 1 comprimido pela manhã, antes do café', '2020-05-10', 2),
(3, 'Fluoxetina', '20', 'mg', 'Cápsula', 'Tomar 1 cápsula pela manhã', '2021-01-15', 2),
(3, 'Lítio', '300', 'mg', 'Comprimido', 'Tomar 1 comprimido após o almoço e 1 após o jantar', '2021-01-15', 2);

-- Gatilhos
INSERT INTO Gatilhos (id_usuario, nome, descricao, categoria, nivel_impacto)
VALUES 
(1, 'Multidões', 'Ambientes com muitas pessoas causam ansiedade', 'Social', 4),
(1, 'Luzes piscando', 'Luzes estroboscópicas ou piscantes causam desconforto', 'Sensorial', 5),
(2, 'Prazos apertados', 'Dificuldade de concentração sob pressão de tempo', 'Emocional', 3),
(3, 'Privação de sono', 'Alterações significativas de humor após noites mal dormidas', 'Físico', 4);

-- Estratégias de Enfrentamento
INSERT INTO Estrategias_Enfrentamento (id_usuario, nome, descricao, categoria, eficacia_media)
VALUES 
(1, 'Respiração profunda', 'Técnica de respiração 4-7-8 para reduzir ansiedade', 'Relaxamento', 4.5),
(1, 'Fones com cancelamento de ruído', 'Usar fones para reduzir estímulos sonoros', 'Sensorial', 4.8),
(2, 'Técnica Pomodoro', 'Dividir tarefas em blocos de 25 minutos com intervalos', 'Produtividade', 4.2),
(3, 'Meditação guiada', 'Sessão de 10 minutos de meditação mindfulness', 'Relaxamento', 3.9);

-- Rotinas
INSERT INTO Rotinas (id_usuario, nome, descricao, horario, dias_semana, duracao_estimada, prioridade, categoria)
VALUES 
(1, 'Meditação matinal', 'Sessão de meditação para começar o dia', '07:30:00', 'Seg,Ter,Qua,Qui,Sex,Sab,Dom', 15, 'Alta', 'Bem-estar'),
(2, 'Exercício físico', 'Caminhada ou corrida leve', '18:00:00', 'Seg,Qua,Sex', 45, 'Média', 'Saúde'),
(3, 'Revisão de medicação', 'Verificar e separar medicamentos para o dia seguinte', '21:00:00', 'Seg,Ter,Qua,Qui,Sex,Sab,Dom', 10, 'Alta', 'Saúde');

-- Metas
INSERT INTO Metas (id_usuario, titulo, descricao, categoria, data_inicio, data_fim, status, progresso, prioridade)
VALUES 
(1, 'Melhorar qualidade do sono', 'Estabelecer rotina de sono consistente', 'Saúde', '2023-01-01', '2023-03-31', 'Em andamento', 65, 'Alta'),
(2, 'Reduzir procrastinação', 'Aplicar técnicas de gerenciamento de tempo', 'Produtividade', '2023-02-01', '2023-04-30', 'Em andamento', 40, 'Média'),
(3, 'Estabilizar humor', 'Identificar padrões e gatilhos de alterações de humor', 'Bem-estar', '2023-01-15', '2023-06-15', 'Em andamento', 55, 'Alta');

-- Criação de Views para análises comuns

-- View para resumo diário de humor
CREATE OR REPLACE VIEW vw_resumo_humor_diario AS
SELECT 
    id_usuario,
    DATE(data_hora) AS data,
    COUNT(*) AS total_registros,
    ROUND(AVG(nivel_humor), 2) AS humor_medio,
    MIN(nivel_humor) AS humor_minimo,
    MAX(nivel_humor) AS humor_maximo,
    GROUP_CONCAT(DISTINCT descricao_humor ORDER BY data_hora) AS descricoes_humor
FROM Registros_Humor
GROUP BY id_usuario, DATE(data_hora);

-- View para aderência à medicação
CREATE OR REPLACE VIEW vw_aderencia_medicacao AS
SELECT 
    rm.id_usuario,
    m.nome AS medicamento,
    DATE(rm.data_hora_prevista) AS data,
    COUNT(*) AS total_doses_previstas,
    SUM(CASE WHEN rm.status = 'Tomado' THEN 1 ELSE 0 END) AS doses_tomadas,
    ROUND((SUM(CASE WHEN rm.status = 'Tomado' THEN 1 ELSE 0 END) / COUNT(*)) * 100, 2) AS percentual_aderencia
FROM Registros_Medicacao rm
JOIN Medicamentos m ON rm.id_medicamento = m.id_medicamento
GROUP BY rm.id_usuario, m.nome, DATE(rm.data_hora_prevista);

-- View para análise de gatilhos e eficácia das estratégias
CREATE OR REPLACE VIEW vw_analise_gatilhos AS
SELECT 
    og.id_usuario,
    g.nome AS gatilho,
    g.categoria,
    COUNT(*) AS total_ocorrencias,
    ROUND(AVG(og.intensidade), 2) AS intensidade_media,
    ROUND(AVG(og.eficacia_estrategias), 2) AS eficacia_media_estrategias,
    GROUP_CONCAT(DISTINCT og.estrategias_utilizadas SEPARATOR '; ') AS estrategias_utilizadas
FROM Ocorrencias_Gatilho og
JOIN Gatilhos g ON og.id_gatilho = g.id_gatilho
GROUP BY og.id_usuario, g.nome, g.categoria;

-- View para qualidade do sono
CREATE OR REPLACE VIEW vw_qualidade_sono AS
SELECT 
    id_usuario,
    DATE(data_inicio) AS data,
    duracao_total,
    qualidade_sono,
    interrupcoes,
    CASE 
        WHEN duracao_total < 360 THEN 'Insuficiente'
        WHEN duracao_total BETWEEN 360 AND 420 THEN 'Adequado'
        ELSE 'Excessivo'
    END AS classificacao_duracao
FROM Registros_Sono;

-- View para progresso de metas
CREATE OR REPLACE VIEW vw_progresso_metas AS
SELECT 
    id_usuario,
    titulo,
    categoria,
    data_inicio,
    data_fim,
    status,
    progresso,
    DATEDIFF(data_fim, CURRENT_DATE()) AS dias_restantes,
    CASE 
        WHEN progresso < 30 AND DATEDIFF(data_fim, CURRENT_DATE()) < 14 THEN 'Atenção'
        WHEN progresso < 60 AND DATEDIFF(data_fim, CURRENT_DATE()) < 7 THEN 'Crítico'
        ELSE 'Normal'
    END AS situacao
FROM Metas
WHERE status = 'Em andamento';

-- Criação de Stored Procedures para operações comuns

-- Procedure para gerar relatório de humor
DELIMITER //
CREATE PROCEDURE sp_relatorio_humor(
    IN p_id_usuario INT,
    IN p_data_inicio DATE,
    IN p_data_fim DATE
)
BEGIN
    SELECT 
        DATE(rh.data_hora) AS data,
        COUNT(*) AS total_registros,
        ROUND(AVG(rh.nivel_humor), 2) AS humor_medio,
        GROUP_CONCAT(DISTINCT rh.descricao_humor ORDER BY rh.data_hora) AS humores,
        GROUP_CONCAT(DISTINCT JSON_EXTRACT(rh.fatores, '$')) AS fatores_influencia
    FROM Registros_Humor rh
    WHERE rh.id_usuario = p_id_usuario
    AND DATE(rh.data_hora) BETWEEN p_data_inicio AND p_data_fim
    GROUP BY DATE(rh.data_hora)
    ORDER BY DATE(rh.data_hora);
    
    -- Correlação com sono
    SELECT 
        'Correlação com Sono' AS analise,
        ROUND(AVG(CASE WHEN rs.duracao_total >= 420 THEN rh.nivel_humor ELSE NULL END), 2) AS humor_medio_com_sono_adequado,
        ROUND(AVG(CASE WHEN rs.duracao_total < 420 THEN rh.nivel_humor ELSE NULL END), 2) AS humor_medio_com_sono_inadequado
    FROM Registros_Humor rh
    JOIN Registros_Sono rs ON rh.id_usuario = rs.id_usuario AND DATE(rh.data_hora) = DATE(rs.data_inicio)
    WHERE rh.id_usuario = p_id_usuario
    AND DATE(rh.data_hora) BETWEEN p_data_inicio AND p_data_fim;
    
    -- Correlação com medicação
    SELECT 
        'Correlação com Medicação' AS analise,
        ROUND(AVG(CASE WHEN rm.status = 'Tomado' THEN rh.nivel_humor ELSE NULL END), 2) AS humor_medio_com_medicacao,
        ROUND(AVG(CASE WHEN rm.status != 'Tomado' THEN rh.nivel_humor ELSE NULL END), 2) AS humor_medio_sem_medicacao
    FROM Registros_Humor rh
    JOIN Registros_Medicacao rm ON rh.id_usuario = rm.id_usuario AND DATE(rh.data_hora) = DATE(rm.data_hora_prevista)
    WHERE rh.id_usuario = p_id_usuario
    AND DATE(rh.data_hora) BETWEEN p_data_inicio AND p_data_fim;
    
    -- Padrões identificados
    SELECT 
        DAYNAME(rh.data_hora) AS dia_semana,
        ROUND(AVG(rh.nivel_humor), 2) AS humor_medio
    FROM Registros_Humor rh
    WHERE rh.id_usuario = p_id_usuario
    AND DATE(rh.data_hora) BETWEEN p_data_inicio AND p_data_fim
    GROUP BY DAYNAME(rh.data_hora)
    ORDER BY FIELD(DAYNAME(rh.data_hora), 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday');
    
    SELECT 
        HOUR(rh.data_hora) AS hora_do_dia,
        ROUND(AVG(rh.nivel_humor), 2) AS humor_medio
    FROM Registros_Humor rh
    WHERE rh.id_usuario = p_id_usuario
    AND DATE(rh.data_hora) BETWEEN p_data_inicio AND p_data_fim
    GROUP BY HOUR(rh.data_hora)
    ORDER BY HOUR(rh.data_hora);
END //
DELIMITER ;

-- Procedure para recomendações de rotina
DELIMITER //
CREATE PROCEDURE sp_recomendacoes_rotina(
    IN p_id_usuario INT
)
BEGIN
    -- Rotinas com maior taxa de conclusão
    SELECT 
        r.nome AS rotina,
        r.categoria,
        COUNT(*) AS total_ocorrencias,
        SUM(CASE WHEN rr.status = 'Concluída' THEN 1 ELSE 0 END) AS vezes_concluida,
        ROUND((SUM(CASE WHEN rr.status = 'Concluída' THEN 1 ELSE 0 END) / COUNT(*)) * 100, 2) AS taxa_conclusao
    FROM Rotinas r
    JOIN Registros_Rotina rr ON r.id_rotina = rr.id_rotina
    WHERE r.id_usuario = p_id_usuario
    GROUP BY r.id_rotina
    ORDER BY taxa_conclusao DESC
    LIMIT 5;
    
    -- Correlação entre rotinas e humor
    SELECT 
        r.nome AS rotina,
        ROUND(AVG(CASE WHEN rr.status = 'Concluída' THEN rh.nivel_humor ELSE NULL END), 2) AS humor_medio_apos_conclusao,
        ROUND(AVG(CASE WHEN rr.status != 'Concluída' THEN rh.nivel_humor ELSE NULL END), 2) AS humor_medio_sem_conclusao
    FROM Rotinas r
    JOIN Registros_Rotina rr ON r.id_rotina = rr.id_rotina
    JOIN Registros_Humor rh ON rr.id_usuario = rh.id_usuario AND DATE(rr.data_realizada) = DATE(rh.data_hora)
    WHERE r.id_usuario = p_id_usuario
    GROUP BY r.id_rotina
    HAVING humor_medio_apos_conclusao > humor_medio_sem_conclusao
    ORDER BY (humor_medio_apos_conclusao - humor_medio_sem_conclusao) DESC
    LIMIT 5;
    
    -- Horários mais produtivos
    SELECT 
        HOUR(rr.data_realizada) AS hora_do_dia,
        COUNT(*) AS total_rotinas_concluidas
    FROM Registros_Rotina rr
    WHERE rr.id_usuario = p_id_usuario
    AND rr.status = 'Concluída'
    GROUP BY HOUR(rr.data_realizada)
    ORDER BY total_rotinas_concluidas DESC
    LIMIT 5;
    
    -- Recomendações baseadas em padrões
    SELECT 
        'Recomendações' AS tipo,
        CASE 
            WHEN EXISTS (SELECT 1 FROM Registros_Rotina rr JOIN Rotinas r ON rr.id_rotina = r.id_rotina 
                         WHERE r.id_usuario = p_id_usuario AND r.categoria = 'Bem-estar' AND rr.status = 'Concluída'
                         GROUP BY r.id_rotina HAVING COUNT(*) > 5) 
            THEN 'Manter rotinas de bem-estar que têm boa aderência'
            ELSE 'Considerar adicionar mais rotinas de bem-estar'
        END AS recomendacao1,
        CASE 
            WHEN EXISTS (SELECT 1 FROM Registros_Rotina rr JOIN Rotinas r ON rr.id_rotina = r.id_rotina 
                         WHERE r.id_usuario = p_id_usuario AND HOUR(r.horario) < 10 AND rr.status = 'Concluída'
                         GROUP BY r.id_rotina HAVING COUNT(*) > 5) 
            THEN 'Rotinas matinais têm boa taxa de conclusão'
            ELSE 'Considerar ajustar horários de rotinas para períodos de maior produtividade'
        END AS recomendacao2
    LIMIT 1;
END //
DELIMITER ;

-- Procedure para análise de gatilhos e estratégias
DELIMITER //
CREATE PROCEDURE sp_analise_gatilhos(
    IN p_id_usuario INT,
    IN p_periodo_dias INT
)
BEGIN
    DECLARE data_limite DATE;
    SET data_limite = DATE_SUB(CURRENT_DATE(), INTERVAL p_periodo_dias DAY);
    
    -- Gatilhos mais frequentes
    SELECT 
        g.nome AS gatilho,
        g.categoria,
        COUNT(*) AS total_ocorrencias,
        ROUND(AVG(og.intensidade), 2) AS intensidade_media
    FROM Gatilhos g
    JOIN Ocorrencias_Gatilho og ON g.id_gatilho = og.id_gatilho
    WHERE g.id_usuario = p_id_usuario
    AND og.data_hora >= data_limite
    GROUP BY g.id_gatilho
    ORDER BY total_ocorrencias DESC, intensidade_media DESC
    LIMIT 5;
    
    -- Estratégias mais eficazes
    SELECT 
        ee.nome AS estrategia,
        ee.categoria,
        COUNT(*) AS vezes_utilizada,
        ROUND(AVG(og.eficacia_estrategias), 2) AS eficacia_media
    FROM Estrategias_Enfrentamento ee
    JOIN Ocorrencias_Gatilho og ON og.estrategias_utilizadas LIKE CONCAT('%', ee.nome, '%')
    WHERE ee.id_usuario = p_id_usuario
    AND og.data_hora >= data_limite
    GROUP BY ee.id_estrategia
    ORDER BY eficacia_media DESC, vezes_utilizada DESC
    LIMIT 5;
    
    -- Correlação entre gatilhos e humor
    SELECT 
        g.nome AS gatilho,
        ROUND(AVG(rh.nivel_humor), 2) AS humor_medio_apos_gatilho
    FROM Gatilhos g
    JOIN Ocorrencias_Gatilho og ON g.id_gatilho = og.id_gatilho
    JOIN Registros_Humor rh ON og.id_usuario = rh.id_usuario 
                            AND DATE(og.data_hora) = DATE(rh.data_hora)
                            AND TIME(rh.data_hora) >= TIME(og.data_hora)
    WHERE g.id_usuario = p_id_usuario
    AND og.data_hora >= data_limite
    GROUP BY g.id_gatilho
    ORDER BY humor_medio_apos_gatilho ASC
    LIMIT 5;
    
    -- Padrões temporais
    SELECT 
        DAYNAME(og.data_hora) AS dia_semana,
        COUNT(*) AS total_ocorrencias
    FROM Ocorrencias_Gatilho og
    WHERE og.id_usuario = p_id_usuario
    AND og.data_hora >= data_limite
    GROUP BY DAYNAME(og.data_hora)
    ORDER BY total_ocorrencias DESC;
    
    SELECT 
        HOUR(og.data_hora) AS hora_do_dia,
        COUNT(*) AS total_ocorrencias
    FROM Ocorrencias_Gatilho og
    WHERE og.id_usuario = p_id_usuario
    AND og.data_hora >= data_limite
    GROUP BY HOUR(og.data_hora)
    ORDER BY total_ocorrencias DESC;
END //
DELIMITER ;

-- Procedure para gerar relatório completo
DELIMITER //
CREATE PROCEDURE sp_gerar_relatorio_completo(
    IN p_id_usuario INT,
    IN p_data_inicio DATE,
    IN p_data_fim DATE,
    IN p_tipo ENUM('Diário', 'Semanal', 'Mensal', 'Personalizado'),
    IN p_categorias SET('Humor', 'Sono', 'Medicação', 'Rotinas', 'Gatilhos', 'Atividade física', 'Tempo de tela')
)
BEGIN
    DECLARE v_conteudo JSON;
    DECLARE v_humor JSON;
    DECLARE v_sono JSON;
    DECLARE v_medicacao JSON;
    DECLARE v_rotinas JSON;
    DECLARE v_gatilhos JSON;
    DECLARE v_atividade JSON;
    DECLARE v_tela JSON;
    
    -- Dados do usuário
    SELECT JSON_OBJECT(
        'nome', u.nome,
        'email', u.email,
        'perfil', (SELECT JSON_ARRAYAGG(JSON_OBJECT('tipo', pn.tipo_neurodivergencia, 'nivel', pn.nivel_suporte))
                  FROM Perfis_Neurodivergencia pn WHERE pn.id_usuario = u.id_usuario)
    ) INTO v_conteudo
    FROM Usuarios u
    WHERE u.id_usuario = p_id_usuario;
    
    -- Resumo de humor
    IF FIND_IN_SET('Humor', p_categorias) > 0 THEN
        SELECT JSON_OBJECT(
            'registros_total', COUNT(*),
            'humor_medio', ROUND(AVG(nivel_humor), 2),
            'humor_minimo', MIN(nivel_humor),
            'humor_maximo', MAX(nivel_humor),
            'detalhes_diarios', JSON_ARRAYAGG(JSON_OBJECT(
                'data', DATE(data_hora),
                'nivel', nivel_humor,
                'descricao', descricao_humor,
                'fatores', fatores
            ))
        ) INTO v_humor
        FROM Registros_Humor
        WHERE id_usuario = p_id_usuario
        AND DATE(data_hora) BETWEEN p_data_inicio AND p_data_fim;
        
        SET v_conteudo = JSON_SET(v_conteudo, '$.humor', v_humor);
    END IF;
    
    -- Resumo de sono
    IF FIND_IN_SET('Sono', p_categorias) > 0 THEN
        SELECT JSON_OBJECT(
            'registros_total', COUNT(*),
            'duracao_media', ROUND(AVG(duracao_total), 2),
            'qualidade_media', ROUND(AVG(qualidade_sono), 2),
            'detalhes_diarios', JSON_ARRAYAGG(JSON_OBJECT(
                'data', DATE(data_inicio),
                'duracao', duracao_total,
                'qualidade', qualidade_sono,
                'interrupcoes', interrupcoes
            ))
        ) INTO v_sono
        FROM Registros_Sono
        WHERE id_usuario = p_id_usuario
        AND DATE(data_inicio) BETWEEN p_data_inicio AND p_data_fim;
        
        SET v_conteudo = JSON_SET(v_conteudo, '$.sono', v_sono);
    END IF;
    
    -- Resumo de medicação
    IF FIND_IN_SET('Medicação', p_categorias) > 0 THEN
        SELECT JSON_OBJECT(
            'aderencia_geral', (SELECT ROUND(AVG(CASE WHEN status = 'Tomado' THEN 1 ELSE 0 END) * 100, 2)
                               FROM Registros_Medicacao
                               WHERE id_usuario = p_id_usuario
                               AND DATE(data_hora_prevista) BETWEEN p_data_inicio AND p_data_fim),
            'medicamentos', (SELECT JSON_ARRAYAGG(JSON_OBJECT(
                                'nome', m.nome,
                                'dosagem', CONCAT(m.dosagem, ' ', m.unidade_dosagem),
                                'aderencia', (SELECT ROUND(AVG(CASE WHEN rm.status = 'Tomado' THEN 1 ELSE 0 END) * 100, 2)
                                              FROM Registros_Medicacao rm
                                              WHERE rm.id_medicamento = m.id_medicamento
                                              AND DATE(rm.data_hora_prevista) BETWEEN p_data_inicio AND p_data_fim)
                            ))
                            FROM Medicamentos m
                            WHERE m.id_usuario = p_id_usuario)
        ) INTO v_medicacao;
        
        SET v_conteudo = JSON_SET(v_conteudo, '$.medicacao', v_medicacao);
    END IF;
    
    -- Resumo de rotinas
    IF FIND_IN_SET('Rotinas', p_categorias) > 0 THEN
        SELECT JSON_OBJECT(
            'aderencia_geral', (SELECT ROUND(AVG(CASE WHEN status = 'Concluída' THEN 1 ELSE 0 END) * 100, 2)
                               FROM Registros_Rotina
                               WHERE id_usuario = p_id_usuario
                               AND DATE(data_prevista) BETWEEN p_data_inicio AND p_data_fim),
            'rotinas', (SELECT JSON_ARRAYAGG(JSON_OBJECT(
                            'nome', r.nome,
                            'categoria', r.categoria,
                            'aderencia', (SELECT ROUND(AVG(CASE WHEN rr.status = 'Concluída' THEN 1 ELSE 0 END) * 100, 2)
                                          FROM Registros_Rotina rr
                                          WHERE rr.id_rotina = r.id_rotina
                                          AND DATE(rr.data_prevista) BETWEEN p_data_inicio AND p_data_fim)
                        ))
                        FROM Rotinas r
                        WHERE r.id_usuario = p_id_usuario)
        ) INTO v_rotinas;
        
        SET v_conteudo = JSON_SET(v_conteudo, '$.rotinas', v_rotinas);
    END IF;
    
    -- Resumo de gatilhos
    IF FIND_IN_SET('Gatilhos', p_categorias) > 0 THEN
        SELECT JSON_OBJECT(
            'ocorrencias_total', (SELECT COUNT(*)
                                 FROM Ocorrencias_Gatilho og
                                 WHERE og.id_usuario = p_id_usuario
                                 AND DATE(og.data_hora) BETWEEN p_data_inicio AND p_data_fim),
            'gatilhos', (SELECT JSON_ARRAYAGG(JSON_OBJECT(
                            'nome', g.nome,
                            'categoria', g.categoria,
                            'ocorrencias', (SELECT COUNT(*)
                                           FROM Ocorrencias_Gatilho og
                                           WHERE og.id_gatilho = g.id_gatilho
                                           AND DATE(og.data_hora) BETWEEN p_data_inicio AND p_data_fim),
                            'intensidade_media', (SELECT ROUND(AVG(og.intensidade), 2)
                                                 FROM Ocorrencias_Gatilho og
                                                 WHERE og.id_gatilho = g.id_gatilho
                                                 AND DATE(og.data_hora) BETWEEN p_data_inicio AND p_data_fim)
                        ))
                        FROM Gatilhos g
                        WHERE g.id_usuario = p_id_usuario)
        ) INTO v_gatilhos;
        
        SET v_conteudo = JSON_SET(v_conteudo, '$.gatilhos', v_gatilhos);
    END IF;
    
    -- Resumo de atividade física
    IF FIND_IN_SET('Atividade física', p_categorias) > 0 THEN
        SELECT JSON_OBJECT(
            'total_minutos', (SELECT SUM(duracao)
                             FROM Atividade_Fisica
                             WHERE id_usuario = p_id_usuario
                             AND DATE(data_hora_inicio) BETWEEN p_data_inicio AND p_data_fim),
            'media_diaria', (SELECT ROUND(SUM(duracao) / DATEDIFF(p_data_fim, p_data_inicio) + 1, 2)
                            FROM Atividade_Fisica
                            WHERE id_usuario = p_id_usuario
                            AND DATE(data_hora_inicio) BETWEEN p_data_inicio AND p_data_fim),
            'impacto_humor', (SELECT ROUND(AVG(humor_depois - humor_antes), 2)
                             FROM Atividade_Fisica
                             WHERE id_usuario = p_id_usuario
                             AND DATE(data_hora_inicio) BETWEEN p_data_inicio AND p_data_fim),
            'atividades', (SELECT JSON_ARRAYAGG(JSON_OBJECT(
                              'tipo', tipo,
                              'duracao_total', SUM(duracao),
                              'intensidade_media', ROUND(AVG(CASE 
                                                              WHEN intensidade = 'Leve' THEN 1
                                                              WHEN intensidade = 'Moderada' THEN 2
                                                              WHEN intensidade = 'Intensa' THEN 3
                                                           END), 2)
                          ))
                          FROM Atividade_Fisica
                          WHERE id_usuario = p_id_usuario
                          AND DATE(data_hora_inicio) BETWEEN p_data_inicio AND p_data_fim
                          GROUP BY tipo)
        ) INTO v_atividade;
        
        SET v_conteudo = JSON_SET(v_conteudo, '$.atividade_fisica', v_atividade);
    END IF;
    
    -- Resumo de tempo de tela
    IF FIND_IN_SET('Tempo de tela', p_categorias) > 0 THEN
        SELECT JSON_OBJECT(
            'tempo_total', (SELECT SUM(tempo_total)
                           FROM Tempo_Tela
                           WHERE id_usuario = p_id_usuario
                           AND data BETWEEN p_data_inicio AND p_data_fim),
            'media_diaria', (SELECT ROUND(SUM(tempo_total) / DATEDIFF(p_data_fim, p_data_inicio) + 1, 2)
                            FROM Tempo_Tela
                            WHERE id_usuario = p_id_usuario
                            AND data BETWEEN p_data_inicio AND p_data_fim),
            'categorias', (SELECT JSON_ARRAYAGG(JSON_OBJECT(
                              'categoria', categoria_app,
                              'tempo_total', SUM(tempo_total),
                              'impacto_medio', ROUND(AVG(CASE 
                                                           WHEN impacto_percebido = 'Muito negativo' THEN 1
                                                           WHEN impacto_percebido = 'Negativo' THEN 2
                                                           WHEN impacto_percebido = 'Neutro' THEN 3
                                                           WHEN impacto_percebido = 'Positivo' THEN 4
                                                           WHEN impacto_percebido = 'Muito positivo' THEN 5
                                                        END), 2)
                          ))
                          FROM Tempo_Tela
                          WHERE id_usuario = p_id_usuario
                          AND data BETWEEN p_data_inicio AND p_data_fim
                          GROUP BY categoria_app)
        ) INTO v_tela;
        
        SET v_conteudo = JSON_SET(v_conteudo, '$.tempo_tela', v_tela);
    END IF;
    
    -- Inserir o relatório na tabela
    INSERT INTO Relatorios (id_usuario, tipo, data_inicio, data_fim, conteudo, categorias_incluidas)
    VALUES (p_id_usuario, p_tipo, p_data_inicio, p_data_fim, v_conteudo, p_categorias);
    
    -- Retornar o ID do relatório gerado
    SELECT LAST_INSERT_ID() AS id_relatorio;
END //
DELIMITER ;

-- Criação de Triggers

-- Trigger para atualizar último acesso do usuário
DELIMITER //
CREATE TRIGGER trg_atualiza_ultimo_acesso
AFTER INSERT ON Registros_Humor
FOR EACH ROW
BEGIN
    UPDATE Usuarios
    SET ultimo_acesso = NOW()
    WHERE id_usuario = NEW.id_usuario;
END //
DELIMITER ;

-- Trigger para alertar sobre gatilhos frequentes
DELIMITER //
CREATE TRIGGER trg_alerta_gatilho_frequente
AFTER INSERT ON Ocorrencias_Gatilho
FOR EACH ROW
BEGIN
    DECLARE v_contagem INT;
    DECLARE v_limite_dias INT DEFAULT 7;
    
    SELECT COUNT(*) INTO v_contagem
    FROM Ocorrencias_Gatilho
    WHERE id_gatilho = NEW.id_gatilho
    AND id_usuario = NEW.id_usuario
    AND data_hora >= DATE_SUB(NOW(), INTERVAL v_limite_dias DAY);
    
    IF v_contagem >= 3 THEN
        -- Aqui seria inserido um registro em uma tabela de alertas ou notificações
        -- Como exemplo, vamos registrar em uma tabela de log
        INSERT INTO Relatorios (id_usuario, tipo, data_inicio, data_fim, conteudo, categorias_incluidas)
        VALUES (
            NEW.id_usuario, 
            'Personalizado', 
            DATE_SUB(CURRENT_DATE(), INTERVAL v_limite_dias DAY),
            CURRENT_DATE(),
            JSON_OBJECT(
                'tipo', 'alerta_gatilho_frequente',
                'gatilho_id', NEW.id_gatilho,
                'ocorrencias', v_contagem,
                'periodo_dias', v_limite_dias,
                'data_alerta', NOW()
            ),
            'Gatilhos'
        );
    END IF;
END //
DELIMITER ;

-- Trigger para alertar sobre metas próximas do vencimento
DELIMITER //
CREATE TRIGGER trg_alerta_meta_proxima_vencimento
AFTER UPDATE ON Metas
FOR EACH ROW
BEGIN
    IF NEW.status = 'Em andamento' AND NEW.progresso < 70 AND 
       DATEDIFF(NEW.data_fim, CURRENT_DATE()) <= 7 AND
       DATEDIFF(NEW.data_fim, CURRENT_DATE()) > 0 THEN
        
        -- Aqui seria inserido um registro em uma tabela de alertas ou notificações
        -- Como exemplo, vamos registrar em uma tabela de log
        INSERT INTO Relatorios (id_usuario, tipo, data_inicio, data_fim, conteudo, categorias_incluidas)
        VALUES (
            NEW.id_usuario, 
            'Personalizado', 
            CURRENT_DATE(),
            NEW.data_fim,
            JSON_OBJECT(
                'tipo', 'alerta_meta_vencimento',
                'meta_id', NEW.id_meta,
                'titulo', NEW.titulo,
                'progresso', NEW.progresso,
                'dias_restantes', DATEDIFF(NEW.data_fim, CURRENT_DATE()),
                'data_alerta', NOW()
            ),
            'Metas'
        );
    END IF;
END //
DELIMITER ;

-- Criação de Events para tarefas agendadas

-- Event para gerar relatórios semanais automaticamente
DELIMITER //
CREATE EVENT evt_gerar_relatorios_semanais
ON SCHEDULE EVERY 1 WEEK STARTS (TIMESTAMP(CURRENT_DATE) + INTERVAL 1 DAY + INTERVAL 1 HOUR)
DO
BEGIN
    DECLARE v_usuario_id INT;
    DECLARE v_data_inicio DATE;
    DECLARE v_data_fim DATE;
    DECLARE v_categorias SET('Humor', 'Sono', 'Medicação', 'Rotinas', 'Gatilhos', 'Atividade física', 'Tempo de tela');
    DECLARE done INT DEFAULT FALSE;
    DECLARE cur CURSOR FOR SELECT id_usuario FROM Usuarios WHERE status = 'Ativo';
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
    SET v_data_fim = DATE_SUB(CURRENT_DATE(), INTERVAL 1 DAY);
    SET v_data_inicio = DATE_SUB(v_data_fim, INTERVAL 6 DAY);
    SET v_categorias = 'Humor,Sono,Medicação,Rotinas,Gatilhos,Atividade física,Tempo de tela';
    
    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO v_usuario_id;
        IF done THEN
            LEAVE read_loop;
        END IF;
        
        CALL sp_gerar_relatorio_completo(v_usuario_id, v_