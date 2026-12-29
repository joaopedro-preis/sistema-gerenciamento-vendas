
CREATE TABLE vendedor (
    idvendedor INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    comissao DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_vendedor PRIMARY KEY (idvendedor)
);

CREATE TABLE cliente (
    idcliente INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    uf CHAR(2) NOT NULL,
    CONSTRAINT pk_cliente PRIMARY KEY (idcliente)
);

CREATE TABLE pedido (
    idpedido INT NOT NULL,
    datapedido DATE NOT NULL,
    valortotal DECIMAL(10,2) NOT NULL,
    idcliente INT NOT NULL,
    idvendedor INT NOT NULL,
    CONSTRAINT pk_pedido PRIMARY KEY (idpedido),
    CONSTRAINT fk_pedido_cliente
        FOREIGN KEY (idcliente) REFERENCES cliente (idcliente),
    CONSTRAINT fk_pedido_vendedor
        FOREIGN KEY (idvendedor) REFERENCES vendedor (idvendedor)
);

INSERT INTO vendedor (idvendedor, nome, comissao) VALUES
(1, 'Ana Souza', 5.00),
(2, 'Bruno Lima', 4.50),
(3, 'Carla Mendes', 6.00),
(4, 'Diego Rocha', 5.50),
(5, 'Elisa Martins', 4.00),
(6, 'Fabio Costa', 5.00),
(7, 'Gabriela Nunes', 6.50),
(8, 'Henrique Alves', 4.50);

INSERT INTO cliente (idcliente, nome, cidade, uf) VALUES
(1, 'Marcos Pereira', 'Criciuma', 'SC'),
(2, 'Juliana Ramos', 'Tubarao', 'SC'),
(3, 'Roberto Silva', 'Florianopolis', 'SC'),
(4, 'Fernanda Costa', 'Criciuma', 'SC'),
(5, 'Lucas Oliveira', 'Porto Alegre', 'RS'),
(6, 'Camila Duarte', 'Icara', 'SC'),
(7, 'Thiago Martins', 'Curitiba', 'PR'),
(8, 'Beatriz Lopes', 'Tubarao', 'SC');

INSERT INTO pedido
(idpedido, datapedido, valortotal, idcliente, idvendedor) VALUES
(101, '2026-03-02', 350.00, 1, 1),
(102, '2026-03-05', 1200.00, 3, 2),
(103, '2026-03-07', 89.90, 1, 3),
(104, '2026-03-10', 540.00, 4, 1),
(105, '2026-03-12', 210.50, 2, 2),
(106, '2026-03-15', 760.00, 3, 4),
(107, '2026-03-18', 150.00, 1, 1),
(108, '2026-03-20', 430.00, 6, 3);
