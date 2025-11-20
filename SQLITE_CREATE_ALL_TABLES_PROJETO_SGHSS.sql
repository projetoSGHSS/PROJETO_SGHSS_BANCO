-- Ativar suporte a chaves estrangeiras
PRAGMA foreign_keys = ON;

-- Tabela Usuario
CREATE TABLE Usuario (
    id INTEGER PRIMARY KEY,
    nome TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    senhaHash TEXT NOT NULL,
    tipo TEXT NOT NULL
);

-- Tabela Auditoria
CREATE TABLE Auditoria (
    id INTEGER PRIMARY KEY,
    acao TEXT NOT NULL,
    dataHora TEXT NOT NULL,
    usuario TEXT NOT NULL
);

-- Tabela AcessoSistema
CREATE TABLE AcessoSistema (
    id INTEGER PRIMARY KEY,
    ultimoLogin TEXT,
    tokenAtivo TEXT
);

-- Tabela Paciente
CREATE TABLE Paciente (
    id INTEGER PRIMARY KEY,
    dataNascimento TEXT NOT NULL,
    historico TEXT,
    FOREIGN KEY (id) REFERENCES Usuario(id) ON DELETE CASCADE
);

-- Tabela ProfissionalSaude
CREATE TABLE ProfissionalSaude (
    id INTEGER PRIMARY KEY,
    especialidade TEXT NOT NULL,
    crm TEXT NOT NULL,
    FOREIGN KEY (id) REFERENCES Usuario(id) ON DELETE CASCADE
);

-- Tabela Administrador
CREATE TABLE Administrador (
    id INTEGER PRIMARY KEY,
    cargo TEXT NOT NULL,
    FOREIGN KEY (id) REFERENCES Usuario(id) ON DELETE CASCADE
);

-- Tabela Consulta
CREATE TABLE Consulta (
    id INTEGER PRIMARY KEY,
    dataHora TEXT NOT NULL,
    status TEXT NOT NULL,
    pacienteId INTEGER NOT NULL,
    profissionalId INTEGER NOT NULL,
    FOREIGN KEY (pacienteId) REFERENCES Paciente(id) ON DELETE CASCADE,
    FOREIGN KEY (profissionalId) REFERENCES ProfissionalSaude(id) ON DELETE CASCADE
);

-- Tabela Teleconsulta
CREATE TABLE Teleconsulta (
    id INTEGER PRIMARY KEY,
    status TEXT NOT NULL,
    linkAcesso TEXT,
    consultaId INTEGER,
    FOREIGN KEY (consultaId) REFERENCES Consulta(id) ON DELETE SET NULL
);

-- Tabela Prontuario
CREATE TABLE Prontuario (
    id INTEGER PRIMARY KEY,
    pacienteId INTEGER NOT NULL,
    profissionalId INTEGER NOT NULL,
    anotacoes TEXT,
    dataRegistro TEXT NOT NULL,
    FOREIGN KEY (pacienteId) REFERENCES Paciente(id) ON DELETE CASCADE,
    FOREIGN KEY (profissionalId) REFERENCES ProfissionalSaude(id) ON DELETE CASCADE
);

-- Tabela Prescricao
CREATE TABLE Prescricao (
    id INTEGER PRIMARY KEY,
    medicamento TEXT NOT NULL,
    dosagem TEXT NOT NULL,
    validade TEXT NOT NULL,
    pacienteId INTEGER NOT NULL,
    profissionalId INTEGER NOT NULL,
    FOREIGN KEY (pacienteId) REFERENCES Paciente(id) ON DELETE CASCADE,
    FOREIGN KEY (profissionalId) REFERENCES ProfissionalSaude(id) ON DELETE CASCADE
);
