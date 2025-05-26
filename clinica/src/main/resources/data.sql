DROP TABLE IF EXISTS consulta;
DROP TABLE IF EXISTS paciente;
DROP TABLE IF EXISTS medico;

CREATE TABLE paciente (
                          id BIGINT NOT NULL PRIMARY KEY AUTO_INCREMENT,
                          nome VARCHAR(100) NOT NULL,
                          cpf VARCHAR(14) UNIQUE NOT NULL,
                          telefone VARCHAR(20),
                          data_nascimento DATE
);

CREATE TABLE medico (
                        id BIGINT NOT NULL PRIMARY KEY AUTO_INCREMENT,
                        nome VARCHAR(100) NOT NULL,
                        crm VARCHAR(20) UNIQUE NOT NULL,
                        especialidade VARCHAR(100)
);

CREATE TABLE consulta (
                          id BIGINT NOT NULL PRIMARY KEY AUTO_INCREMENT,
                          paciente_id BIGINT NOT NULL,
                          medico_id BIGINT NOT NULL,
                          data_consulta DATE NOT NULL,
                          descricao TEXT,
                          valor DECIMAL(10,2),
                          CONSTRAINT fk_paciente FOREIGN KEY (paciente_id) REFERENCES paciente(id),
                          CONSTRAINT fk_medico FOREIGN KEY (medico_id) REFERENCES medico(id)
);

INSERT INTO paciente (nome, cpf, telefone, data_nascimento) VALUES
                                                                ('João Silva', '123.456.789-00', '(99) 99999-9999', '1985-04-10'),
                                                                ('Maria Oliveira', '987.654.321-00', '(99) 98888-8888', '1990-07-20');

INSERT INTO medico (nome, crm, especialidade) VALUES
                                                  ('Dr. Carlos Souza', 'CRM123456', 'Cardiologia'),
                                                  ('Dra. Ana Pereira', 'CRM654321', 'Pediatria');

INSERT INTO consulta (paciente_id, medico_id, data_consulta, descricao, valor) VALUES
                                                                                   (1, 1, '2025-05-20', 'Consulta cardiológica', 300.00),
                                                                                   (2, 2, '2025-05-22', 'Consulta pediátrica', 250.00);
