CREATE TABLE clientes (
  id SERIAL PRIMARY KEY,
  nome VARCHAR(100),
  email VARCHAR(100) UNIQUE
);

CREATE TABLE pedidos (
  id SERIAL PRIMARY KEY,
  cliente_id INT NOT NULL REFERENCES clientes(id),
  produto VARCHAR(100) NOT NULL,
  valor DECIMAL(10,2) NOT NULL
);

INSERT INTO clientes (nome, email) VALUES
('Gustavo Miroto', 'gustavomiro@email.com'),
('Marilia Atila', 'marilia0101@email.com'),
('Ana Costa', 'anacosta@email.com');

INSERT INTO pedidos (cliente_id, produto, valor) VALUES
(1, 'Notebook', 3500.00),
(1, 'Teclado', 80.00),
(2, 'Celular', 2000.00),
(3, 'Fone de Ouvido', 150.00);

