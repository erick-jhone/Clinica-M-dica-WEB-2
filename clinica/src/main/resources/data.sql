DROP TABLE IF EXISTS consulta;
DROP TABLE IF EXISTS paciente;
DROP TABLE IF EXISTS medico;
DROP TABLE IF EXISTS pessoa;

CREATE TABLE pessoa (
                        id BIGINT NOT NULL PRIMARY KEY AUTO_INCREMENT,
                        nome VARCHAR(100) NOT NULL
);

CREATE TABLE paciente (
                          id BIGINT NOT NULL PRIMARY KEY,
                          cpf VARCHAR(14) UNIQUE NOT NULL,
                          telefone VARCHAR(20),
                          data_nascimento DATE,
                          CONSTRAINT fk_pessoa_paciente FOREIGN KEY (id) REFERENCES pessoa(id)
);

CREATE TABLE medico (
                        id BIGINT NOT NULL PRIMARY KEY,
                        crm VARCHAR(20) UNIQUE NOT NULL,
                        especialidade VARCHAR(100),
                        CONSTRAINT fk_pessoa_medico FOREIGN KEY (id) REFERENCES pessoa(id)
);

CREATE TABLE consulta (
                          id BIGINT NOT NULL PRIMARY KEY AUTO_INCREMENT,
                          paciente_id BIGINT NOT NULL,
                          medico_id BIGINT NOT NULL,
                          data DATE NOT NULL,
                          descricao TEXT,
                          valor DECIMAL(10,2),
                          CONSTRAINT fk_paciente FOREIGN KEY (paciente_id) REFERENCES paciente(id),
                          CONSTRAINT fk_medico FOREIGN KEY (medico_id) REFERENCES medico(id)
);


INSERT INTO pessoa (nome) VALUES
                              ('João Silva'),
                              ('Maria Oliveira'),
                              ('Carlos Souza'),
                              ('Ana Pereira'),
                              ('Marcos Santos'),
                              ('Patrícia Almeida'),
                              ('Roberto Lima'),
                              ('Fernanda Costa');

INSERT INTO paciente (id, cpf, telefone, data_nascimento) VALUES
                                                              (1, '123.456.789-00', '(11) 98765-4321', '1985-03-12'),
                                                              (2, '987.654.321-11', '(21) 91234-5678', '1990-07-25'),
                                                              (3, '111.222.333-44', '(31) 99876-5432', '1978-11-30'),
                                                              (4, '555.666.777-88', '(41) 97654-3210', '2000-01-15'),
                                                              (5, '999.888.777-66', '(51) 91234-0000', '1965-05-20'),
                                                              (6, '444.333.222-11', '(61) 98765-0000', '1995-10-10'),
                                                              (7, '222.111.000-99', '(71) 97654-1111', '1988-08-08'),
                                                              (8, '777.666.555-44', '(81) 91234-2222', '1972-12-12');

INSERT INTO medico (id, crm, especialidade) VALUES
                                                (3, 'CRM12345', 'Cardiologia'),
                                                (5, 'CRM54321', 'Dermatologia'),
                                                (6, 'CRM67890', 'Pediatria'),
                                                (7, 'CRM09876', 'Ortopedia'),
                                                (8, 'CRM13579', 'Ginecologia'),
                                                (1, 'CRM24680', 'Neurologia'),
                                                (2, 'CRM11223', 'Psiquiatria'),
                                                (4, 'CRM44556', 'Oftalmologia');

INSERT INTO consulta (paciente_id, medico_id, data, descricao, valor) VALUES
                                                                          (1, 3, '2025-05-01', 'Consulta de rotina cardiológica', 150.00),
                                                                          (2, 5, '2025-05-03', 'Avaliação dermatológica', 120.00),
                                                                          (3, 6, '2025-05-05', 'Consulta pediátrica', 100.00),
                                                                          (4, 7, '2025-05-07', 'Avaliação ortopédica', 200.00),
                                                                          (5, 8, '2025-05-10', 'Consulta ginecológica', 180.00),
                                                                          (6, 1, '2025-05-12', 'Consulta neurológica', 220.00),
                                                                          (7, 2, '2025-05-15', 'Consulta psiquiátrica', 170.00),
                                                                          (8, 4, '2025-05-18', 'Consulta oftalmológica', 130.00);