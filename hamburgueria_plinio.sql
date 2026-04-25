-- Banco de dados da Hamburgueria do Plínio
-- Grupo 16: Breno Rocha, Pedro Braga e Rafael Oliveira

-- CLIENTE
CREATE TABLE Cliente (
    cpf VARCHAR(11) PRIMARY KEY,
    nome VARCHAR(100),
    telefone VARCHAR(15),
    endereco VARCHAR(200)
);

-- PRODUTO
CREATE TABLE Produto (
    cod_produto INT PRIMARY KEY,
    nome VARCHAR(100),
    descricao VARCHAR(200),
    preco DECIMAL(10, 2)
);

-- INGREDIENTE
CREATE TABLE Ingrediente (
    cod_ingrediente INT PRIMARY KEY,
    nome VARCHAR(100),
    qtd_estoque INT
);

-- FUNCIONARIO
CREATE TABLE Funcionario (
    cpf VARCHAR(11) PRIMARY KEY,
    nome VARCHAR(100),
    endereco VARCHAR(200),
    genero VARCHAR(20),
    data_nascimento DATE,
    salario DECIMAL(10, 2),
    cargo VARCHAR(20)
);

-- COZINHEIRO
CREATE TABLE Cozinheiro (
    cpf VARCHAR(11) PRIMARY KEY,
    especialidade VARCHAR(100),
    FOREIGN KEY (cpf) REFERENCES Funcionario(cpf)
);

-- ATENDENTE
CREATE TABLE Atendente (
    cpf VARCHAR(11) PRIMARY KEY,
    setor VARCHAR(80),
    horario_trabalho VARCHAR(50),
    FOREIGN KEY (cpf) REFERENCES Funcionario(cpf)
);

-- ENTREGADOR
CREATE TABLE Entregador (
    cpf VARCHAR(11) PRIMARY KEY,
    tipo_veiculo VARCHAR(50),
    jornada_trabalho VARCHAR(50),
    FOREIGN KEY (cpf) REFERENCES Funcionario(cpf)
);

-- FAXINEIRO
CREATE TABLE Faxineiro (
    cpf VARCHAR(11) PRIMARY KEY,
    turno VARCHAR(20),
    area VARCHAR(100),
    FOREIGN KEY (cpf) REFERENCES Funcionario(cpf)
);

-- GERENTE
CREATE TABLE Gerente (
    cpf VARCHAR(11) PRIMARY KEY,
    bonus DECIMAL(10, 2),
    tempo_cargo INT,
    FOREIGN KEY (cpf) REFERENCES Funcionario(cpf)
);

-- PAGAMENTO
CREATE TABLE Pagamento (
    cod_pagamento INT PRIMARY KEY,
    forma VARCHAR(20),
    valor DECIMAL(10, 2)
);

-- PEDIDO
CREATE TABLE Pedido (
    num_pedido INT PRIMARY KEY,
    data_pedido DATE,
    valor_total DECIMAL(10, 2),
    cpf_cliente VARCHAR(11),
    cod_pagamento INT,
    FOREIGN KEY (cpf_cliente) REFERENCES Cliente(cpf),
    FOREIGN KEY (cod_pagamento) REFERENCES Pagamento(cod_pagamento)
);

-- ENTREGA
CREATE TABLE Entrega (
    cod_entrega INT PRIMARY KEY,
    num_pedido INT,
    endereco_entrega VARCHAR(200),
    horario_saida TIMESTAMP,
    horario_chegada TIMESTAMP,
    FOREIGN KEY (num_pedido) REFERENCES Pedido(num_pedido)
);

-- PEDIDO tem PRODUTO (N:M)
CREATE TABLE Contem (
    num_pedido INT,
    cod_produto INT,
    quantidade INT,
    PRIMARY KEY (num_pedido, cod_produto),
    FOREIGN KEY (num_pedido) REFERENCES Pedido(num_pedido),
    FOREIGN KEY (cod_produto) REFERENCES Produto(cod_produto)
);

-- PRODUTO usa INGREDIENTE (N:M)
CREATE TABLE Composto (
    cod_produto INT,
    cod_ingrediente INT,
    quant_utilizada DECIMAL(10, 3),
    PRIMARY KEY (cod_produto, cod_ingrediente),
    FOREIGN KEY (cod_produto) REFERENCES Produto(cod_produto),
    FOREIGN KEY (cod_ingrediente) REFERENCES Ingrediente(cod_ingrediente)
);

-- COZINHEIRO faz PRODUTO (N:M)
CREATE TABLE Cozinha (
    cpf_cozinheiro VARCHAR(11),
    cod_produto INT,
    PRIMARY KEY (cpf_cozinheiro, cod_produto),
    FOREIGN KEY (cpf_cozinheiro) REFERENCES Cozinheiro(cpf),
    FOREIGN KEY (cod_produto) REFERENCES Produto(cod_produto)
);

-- ATENDENTE atende PEDIDO (1:N)
CREATE TABLE Atende (
    num_pedido INT PRIMARY KEY,
    cpf_atendente VARCHAR(11),
    FOREIGN KEY (num_pedido) REFERENCES Pedido(num_pedido),
    FOREIGN KEY (cpf_atendente) REFERENCES Atendente(cpf)
);

-- ENTREGADOR faz ENTREGA (1:N)
CREATE TABLE Realiza_Entrega (
    cod_entrega INT PRIMARY KEY,
    cpf_entregador VARCHAR(11),
    FOREIGN KEY (cod_entrega) REFERENCES Entrega(cod_entrega),
    FOREIGN KEY (cpf_entregador) REFERENCES Entregador(cpf)
);
