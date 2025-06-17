# DROP TABLE IF EXISTS consulta;
# DROP TABLE IF EXISTS paciente;
# DROP TABLE IF EXISTS medico;
# DROP TABLE IF EXISTS pessoa;

CREATE TABLE IF NOT EXISTS pessoa (
                        id BIGINT NOT NULL PRIMARY KEY AUTO_INCREMENT,
                        nome VARCHAR(100) NOT NULL
);

CREATE TABLE  IF NOT EXISTS paciente (
                          id BIGINT NOT NULL PRIMARY KEY,
                          cpf VARCHAR(14) UNIQUE NOT NULL,
                          telefone VARCHAR(20),
                          data_nascimento DATE,
                          CONSTRAINT fk_pessoa_paciente FOREIGN KEY (id) REFERENCES pessoa(id)
);

CREATE TABLE IF NOT EXISTS  medico (
                        id BIGINT NOT NULL PRIMARY KEY,
                        crm VARCHAR(20) UNIQUE NOT NULL,
                        especialidade VARCHAR(100),
                        CONSTRAINT fk_pessoa_medico FOREIGN KEY (id) REFERENCES pessoa(id)
);

CREATE TABLE IF NOT EXISTS  consulta (
                          id BIGINT NOT NULL PRIMARY KEY AUTO_INCREMENT,
                          paciente_id BIGINT NOT NULL,
                          medico_id BIGINT NOT NULL,
                          data DATE NOT NULL,
                          descricao TEXT,
                          CONSTRAINT fk_paciente FOREIGN KEY (paciente_id) REFERENCES paciente(id),
                          CONSTRAINT fk_medico FOREIGN KEY (medico_id) REFERENCES medico(id)
);

INSERT IGNORE INTO pessoa (id, nome) VALUES
                                         (1, 'João Silva'),
                                         (2, 'Maria Oliveira'),
                                         (3, 'Carlos Souza'),
                                         (4, 'Ana Pereira'),
                                         (5, 'Marcos Santos'),
                                         (6, 'Patrícia Almeida');;

INSERT IGNORE INTO paciente (id, cpf, telefone, data_nascimento) VALUES
                                                                     (1, '123.456.789-00', '(11) 98765-4321', '1985-03-12'),
                                                                     (2, '987.654.321-11', '(21) 91234-5678', '1990-07-25'),
                                                                     (3, '111.222.333-44', '(31) 99876-5432', '1978-11-30');


INSERT IGNORE INTO medico (id, crm, especialidade) VALUES
                                                       (4, 'CRM12345', 'Cardiologia'),
                                                       (5, 'CRM54321', 'Dermatologia'),
                                                       (6, 'CRM67890', 'Pediatria');

INSERT IGNORE INTO consulta (paciente_id, medico_id, data, descricao) VALUES
                                                                                 (1, 4, '2025-05-01', 'Consulta de rotina cardiológica'),
                                                                                 (2, 5, '2025-05-03', 'Avaliação dermatológica'),
                                                                                 (3, 6, '2025-05-05', 'Consulta pediátrica');
