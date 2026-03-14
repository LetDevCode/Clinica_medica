-- Criação do banco

DROP DATABASE IF EXISTS sismedic;
CREATE DATABASE sismedic CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sismedic;

-- Tabelas

CREATE TABLE pacientes (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    data_nascimento DATE,
    telefone VARCHAR(30),
    email VARCHAR(150),
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


CREATE TABLE especialidades (
    id_especialidade INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


CREATE TABLE convenios (
    id_convenio INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    tipo_plano VARCHAR(50),
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


CREATE TABLE medicos (
    id_medico INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    crm VARCHAR(50) UNIQUE NOT NULL,
    id_especialidade INT,
    telefone VARCHAR(30),
    email VARCHAR(150),
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_medicos_especialidades FOREIGN KEY (id_especialidade)
        REFERENCES especialidades(id_especialidade)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


CREATE TABLE consultas (
    id_consulta INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT NOT NULL,
    id_medico INT NOT NULL,
    id_convenio INT NULL,
    data_consulta DATETIME NOT NULL,
    valor DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    status_pagamento ENUM('PAGO','PENDENTE','CANCELADO') DEFAULT 'PENDENTE',
    observacoes TEXT,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_consultas_pacientes FOREIGN KEY (id_paciente)
        REFERENCES pacientes(id_paciente)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_consultas_medicos FOREIGN KEY (id_medico)
        REFERENCES medicos(id_medico)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_consultas_convenios FOREIGN KEY (id_convenio)
        REFERENCES convenios(id_convenio)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- Índices 
CREATE INDEX idx_consulta_data ON consultas(data_consulta);
CREATE INDEX idx_consulta_paciente ON consultas(id_paciente);
CREATE INDEX idx_consulta_medico ON consultas(id_medico);
CREATE INDEX idx_consulta_convenio ON consultas(id_convenio);
CREATE INDEX idx_consulta_status ON consultas(status_pagamento);


-- Dados
INSERT INTO especialidades (nome, descricao) VALUES
('Cardiologia', 'Doenças do coração e sistema circulatório'),
('Dermatologia', 'Tratamento de doenças da pele'),
('Pediatria', 'Cuidado médico de crianças'),
('Ortopedia', 'Trata ossos e músculos'),
('Oncologia', 'Diagnostica e trata o câncer'),
('Ginecologia', 'Saúde da mulher'),
('Clínica Geral','Atendimento geral');


INSERT INTO convenios (nome, tipo_plano) VALUES
('Saúde Total', 'Premium'),
('Vida Bem', 'Básico'),
('MediPlus', 'Empresarial'),
('Unisaúde', 'Gold'),
('Particular', 'Particular');


INSERT INTO pacientes (nome, data_nascimento, telefone, email) VALUES
('Ana Rodolfa', '1990-12-31', '62 98765-4321', 'ana.rodolfa@gmail.com'),
('Josefina Santos', '2000-03-07', '66 91234-5678', 'josefina.santos@gmail.com'),
('Tayna Feiosa', '2007-11-18', '61 98276-4904', 'tayna.feiosa@gmail.com'),
('Mariana Torres', '2000-07-30', '11 93333-4444', 'mariana.torres@gmail.com'),
('João Pereira', '1978-11-02', '44 99999-8888', 'joao.pereira@gmail.com'),
('Carlos Eduardo', '1985-05-10', '21 98888-7777', 'carlos.eduardo@gmail.com'),
('Beatriz Lima', '1995-02-20', '31 97777-6666', 'beatriz.lima@gmail.com');


INSERT INTO medicos (nome, crm, id_especialidade, telefone, email) VALUES
('Dr. Lucas Moura', 'CRM1234', 1, '11 4000-1000', 'lucas.moura@clinica.com'),
('Dra. Gabriela Guimaraes', 'CRM5678', 2, '21 4000-2000', 'gabriela.guimaraes@clinica.com'),
('Dr. Pablo Maia', 'CRM9012', 3, '31 4000-3000', 'pablo.maia@clinica.com'),
('Dra. Nyeme Costa', 'CRM3456', 4, '41 4000-4000', 'nyeme.costa@clinica.com'),
('Dr. Roberto Carlos', 'CRM7890', 5, '61 4000-5000', 'roberto.carlos@clinica.com'),
('Dra. Marina Silva', 'CRM1122', 6, '71 4000-6000', 'marina.silva@clinica.com'),
('Dr. Rafael Pinto', 'CRM3344', 7, '81 4000-7000', 'rafael.pinto@clinica.com');


INSERT INTO consultas (id_paciente, id_medico, id_convenio, data_consulta, valor, status_pagamento, observacoes) VALUES
(1, 1, 1, '2024-10-01 09:00:00', 250.00, 'PAGO', 'Retorno rotina'),
(1, 2, 2, '2024-11-02 10:30:00', 180.00, 'PAGO', 'Dermatologia - manchas'),
(2, 3, 3, '2024-10-15 14:00:00', 200.00, 'PENDENTE', 'Primeira consulta pediatria'),
(3, 1, 1, '2024-11-01 11:00:00', 250.00, 'PAGO', 'Avaliação cardiológica'),
(3, 4, 4, '2024-11-05 08:30:00', 300.00, 'PAGO', 'Ortopedia - fratura'),
(4, 5, 2, '2024-10-25 16:00:00', 220.00, 'PAGO', 'Consulta oncologia'),
(4, 5, 2, '2024-11-05 16:00:00', 220.00, 'PENDENTE', 'Retorno oncologia'),
(5, 3, 3, '2024-11-07 09:30:00', 200.00, 'PAGO', 'Pediatria - vacina'),
(5, 2, 2, '2024-11-09 15:00:00', 180.00, 'PAGO', 'Dermatologia - cuidado'),
(6, 1, 1, '2024-10-20 10:00:00', 250.00, 'CANCELADO', 'Cancelada pelo paciente'),
(7, 7, NULL, '2024-11-10 13:00:00', 120.00, 'PAGO', 'Clínica geral - particular'),
(2, 4, NULL, '2024-11-12 09:00:00', 180.00, 'PAGO', 'Ortopedia - avaliação'),
(1, 6, 5, '2024-11-15 11:30:00', 220.00, 'PENDENTE', 'Ginecologia - consulta inicial');


-- Views 
CREATE OR REPLACE VIEW vw_consultas_30dias AS
SELECT c.id_consulta, c.data_consulta, p.nome AS paciente, m.nome AS medico, e.nome AS especialidade,
       COALESCE(conv.nome,'Particular') AS convenio, c.valor, c.status_pagamento, c.observacoes
FROM consultas c
JOIN pacientes p ON p.id_paciente = c.id_paciente
JOIN medicos m ON m.id_medico = c.id_medico
LEFT JOIN especialidades e ON e.id_especialidade = m.id_especialidade
LEFT JOIN convenios conv ON conv.id_convenio = c.id_convenio
WHERE c.data_consulta BETWEEN DATE_SUB(NOW(), INTERVAL 30 DAY) AND NOW();

CREATE OR REPLACE VIEW vw_faturamento_por_convenio AS
SELECT COALESCE(conv.id_convenio,0) AS id_convenio, COALESCE(conv.nome,'Particular') AS convenio,
       SUM(CASE WHEN c.status_pagamento='PAGO' THEN c.valor ELSE 0 END) AS faturamento_pago,
       SUM(CASE WHEN c.status_pagamento='PENDENTE' THEN c.valor ELSE 0 END) AS faturamento_pendente
FROM consultas c
LEFT JOIN convenios conv ON conv.id_convenio = c.id_convenio
WHERE YEAR(c.data_consulta) = YEAR(CURDATE())
GROUP BY conv.id_convenio, conv.nome;

CREATE OR REPLACE VIEW vw_medicos_resumo_mes AS
SELECT m.id_medico, m.nome,
       COUNT(DISTINCT CASE WHEN MONTH(c.data_consulta)=MONTH(CURDATE()) AND YEAR(c.data_consulta)=YEAR(CURDATE()) THEN c.id_paciente END) AS pacientes_distintos_mes,
       COUNT(CASE WHEN MONTH(c.data_consulta)=MONTH(CURDATE()) AND YEAR(c.data_consulta)=YEAR(CURDATE()) THEN 1 END) AS total_consultas_mes
FROM medicos m
LEFT JOIN consultas c ON c.id_medico = m.id_medico
GROUP BY m.id_medico, m.nome;


SET @max_date := (SELECT IFNULL(MAX(data_consulta), NOW()) FROM consultas);
SET @start_30 := DATE_SUB(@max_date, INTERVAL 30 DAY);
SET @month_ref := MONTH(@max_date);
SET @year_ref := YEAR(@max_date);

SELECT @max_date AS referencia_max_data, @start_30 AS inicio_30dias, @month_ref AS mes_ref, @year_ref AS ano_ref;



-- Pacientes que realizaram consultas em mais de uma especialidade
WITH pacientes_cnt AS (
  SELECT p.id_paciente, p.nome, COUNT(DISTINCT e.id_especialidade) AS cnt_especialidades
  FROM pacientes p
  JOIN consultas c ON c.id_paciente = p.id_paciente
  JOIN medicos m ON m.id_medico = c.id_medico
  JOIN especialidades e ON e.id_especialidade = m.id_especialidade
  GROUP BY p.id_paciente, p.nome
)
SELECT id_paciente, nome, cnt_especialidades
FROM pacientes_cnt
WHERE cnt_especialidades > 1
UNION ALL
SELECT id_paciente, nome, cnt_especialidades
FROM pacientes_cnt
WHERE cnt_especialidades = (SELECT IFNULL(MAX(cnt_especialidades),0) FROM pacientes_cnt)
  AND NOT EXISTS (SELECT 1 FROM pacientes_cnt WHERE cnt_especialidades > 1);


-- Médicos que atenderam mais de 10 pacientes no mês da última data do banco
WITH medicos_cnt AS (
  SELECT m.id_medico, m.nome, COUNT(DISTINCT c.id_paciente) AS pacientes_distintos
  FROM medicos m
  JOIN consultas c ON c.id_medico = m.id_medico
  WHERE MONTH(c.data_consulta) = @month_ref AND YEAR(c.data_consulta) = @year_ref
    AND c.status_pagamento <> 'CANCELADO'
  GROUP BY m.id_medico, m.nome
)
SELECT id_medico, nome, pacientes_distintos
FROM medicos_cnt
WHERE pacientes_distintos > 10
UNION ALL
SELECT id_medico, nome, pacientes_distintos
FROM medicos_cnt
WHERE NOT EXISTS (SELECT 1 FROM medicos_cnt WHERE pacientes_distintos > 10)
ORDER BY pacientes_distintos DESC
LIMIT 5;


-- Consultas pagas por convênio específico
SET @conv_nome := 'Unisaúde';

WITH conv_pagos AS (
  SELECT c.id_consulta, p.nome AS paciente, m.nome AS medico, conv.nome AS convenio, c.data_consulta, c.valor
  FROM consultas c
  JOIN pacientes p ON p.id_paciente = c.id_paciente
  JOIN medicos m ON m.id_medico = c.id_medico
  JOIN convenios conv ON conv.id_convenio = c.id_convenio
  WHERE conv.nome = @conv_nome AND c.status_pagamento = 'PAGO'
)
SELECT * FROM conv_pagos
UNION ALL
SELECT c.id_consulta, p.nome AS paciente, m.nome AS medico, conv.nome AS convenio, c.data_consulta, c.valor
FROM consultas c
JOIN pacientes p ON p.id_paciente = c.id_paciente
JOIN medicos m ON m.id_medico = c.id_medico
JOIN convenios conv ON conv.id_convenio = c.id_convenio
WHERE c.status_pagamento = 'PAGO'
  AND conv.id_convenio = (
    SELECT conv2.id_convenio FROM convenios conv2
    JOIN consultas c2 ON c2.id_convenio = conv2.id_convenio AND c2.status_pagamento = 'PAGO'
    GROUP BY conv2.id_convenio
    ORDER BY SUM(c2.valor) DESC
    LIMIT 1
  )
  AND NOT EXISTS (SELECT 1 FROM conv_pagos)
ORDER BY data_consulta DESC
LIMIT 20;



-- Pacientes que nunca retornaram após a primeira consulta
WITH pacientes_total AS (
  SELECT p.id_paciente, p.nome, COUNT(*) AS total_consultas, MIN(c.data_consulta) AS primeira_consulta
  FROM pacientes p
  JOIN consultas c ON c.id_paciente = p.id_paciente
  GROUP BY p.id_paciente, p.nome
)
SELECT id_paciente, nome, primeira_consulta, total_consultas
FROM pacientes_total
WHERE total_consultas = 1
UNION ALL
SELECT id_paciente, nome, primeira_consulta, total_consultas
FROM pacientes_total
WHERE NOT EXISTS (SELECT 1 FROM pacientes_total WHERE total_consultas = 1)
ORDER BY total_consultas ASC
LIMIT 5;

-- specialidades com maior faturamento 
SELECT e.id_especialidade, e.nome AS especialidade,
       COALESCE(SUM(CASE WHEN c.status_pagamento='PAGO' THEN c.valor ELSE 0 END),0) AS total_faturamento
FROM especialidades e
LEFT JOIN medicos m ON m.id_especialidade = e.id_especialidade
LEFT JOIN consultas c ON c.id_medico = m.id_medico
GROUP BY e.id_especialidade, e.nome
ORDER BY total_faturamento DESC;


-- Médicos sem consultas agendadas na "semana" de referência
WITH med_semana AS (
  SELECT m.id_medico, m.nome,
         COUNT(c.id_consulta) AS total_consultas_semana
  FROM medicos m
  LEFT JOIN consultas c ON c.id_medico = m.id_medico
    AND c.data_consulta BETWEEN @max_date AND DATE_ADD(@max_date, INTERVAL 6 DAY)
  GROUP BY m.id_medico, m.nome
)
SELECT id_medico, nome
FROM med_semana
WHERE total_consultas_semana = 0
UNION ALL
SELECT id_medico, nome
FROM med_semana
WHERE NOT EXISTS (SELECT 1 FROM med_semana WHERE total_consultas_semana = 0)
ORDER BY total_consultas_semana ASC
LIMIT 5;


-- Pacientes atendidos por mais de um médico
WITH paciente_med_cnt AS (
  SELECT p.id_paciente, p.nome, COUNT(DISTINCT c.id_medico) AS qtd_medicos
  FROM pacientes p
  JOIN consultas c ON c.id_paciente = p.id_paciente
  GROUP BY p.id_paciente, p.nome
)
SELECT id_paciente, nome, qtd_medicos
FROM paciente_med_cnt
WHERE qtd_medicos > 1
UNION ALL
SELECT id_paciente, nome, qtd_medicos
FROM paciente_med_cnt
WHERE NOT EXISTS (SELECT 1 FROM paciente_med_cnt WHERE qtd_medicos > 1)
ORDER BY qtd_medicos DESC
LIMIT 5;


-- Total de faturamento por convênio
SELECT conv.id_convenio, conv.nome AS convenio,
       COALESCE(SUM(CASE WHEN c.status_pagamento='PAGO' THEN c.valor ELSE 0 END),0) AS faturamento_total
FROM convenios conv
LEFT JOIN consultas c ON c.id_convenio = conv.id_convenio
GROUP BY conv.id_convenio, conv.nome
ORDER BY faturamento_total DESC;


-- Consultas realizadas em determinado período 
SELECT c.id_consulta, c.data_consulta, p.nome AS paciente, m.nome AS medico, c.valor, c.status_pagamento
FROM consultas c
JOIN pacientes p ON p.id_paciente = c.id_paciente
JOIN medicos m ON m.id_medico = c.id_medico
WHERE c.data_consulta BETWEEN @start_30 AND @max_date
ORDER BY c.data_consulta DESC;


-- Média de consultas por paciente
SELECT ROUND(
  IFNULL((SELECT COUNT(*) FROM consultas),0) /
  NULLIF((SELECT COUNT(DISTINCT id_paciente) FROM consultas),0)
,2) AS media_consultas_por_paciente;

