-- Remove as tabelas se existirem
DROP TABLE IF EXISTS consulta;
DROP TABLE IF EXISTS paciente;
DROP TABLE IF EXISTS medico;
DROP TABLE IF EXISTS pessoa;

-- Tabela mãe (superclasse)
CREATE TABLE pessoa (
                        id BIGINT NOT NULL PRIMARY KEY AUTO_INCREMENT,
                        nome VARCHAR(100) NOT NULL
);

-- Tabela paciente (subclasse)
CREATE TABLE paciente (
                          id BIGINT NOT NULL PRIMARY KEY,
                          cpf VARCHAR(14) UNIQUE NOT NULL,
                          telefone VARCHAR(20),
                          data_nascimento DATE,
                          CONSTRAINT fk_pessoa_paciente FOREIGN KEY (id) REFERENCES pessoa(id)
);

-- Tabela medico (subclasse)
CREATE TABLE medico (
                        id BIGINT NOT NULL PRIMARY KEY,
                        crm VARCHAR(20) UNIQUE NOT NULL,
                        especialidade VARCHAR(100),
                        CONSTRAINT fk_pessoa_medico FOREIGN KEY (id) REFERENCES pessoa(id)
);

-- Tabela consulta (relacionamento entre paciente e médico)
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
