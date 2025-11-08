CREATE TABLE cursos (
    id SERIAL PRIMARY KEY, 
    nome_curso VARCHAR(255) NOT NULL 
	
);

CREATE TABLE alunos (
    id INTEGER PRIMARY KEY,
    nome TEXT NOT NULL,
    email TEXT UNIQUE,
    curso_id INTEGER,
    
 
    FOREIGN KEY (curso_id) REFERENCES cursos(id)
);

INSERT INTO cursos (id, nome_curso) VALUES (1, 'Análise e Desenvolvimento de Sistemas');
INSERT INTO cursos (id, nome_curso) VALUES (2, 'Engenharia de Produção');
INSERT INTO cursos (id, nome_curso) VALUES (3, 'Marketing Digital');

INSERT INTO alunos (id, nome, email, curso_id) VALUES (101, 'João Silva', 'joao.silva@email.com', 1); -- Curso ID 1
INSERT INTO alunos (id, nome, email, curso_id) VALUES (102, 'Maria Santos', 'maria.santos@email.com', 2); -- Curso ID 2
INSERT INTO alunos (id, nome, email, curso_id) VALUES (103, 'Pedro Costa', 'pedro.costa@email.com', 1); -- Curso ID 1
INSERT INTO alunos (id, nome, email, curso_id) VALUES (104, 'Ana Oliveira', 'ana.oliveira@email.com', 3); -- Curso ID 3

SELECT * FROM alunos;
