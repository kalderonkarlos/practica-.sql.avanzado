CREATE TABLE profesores (
  profesor_id SERIAL PRIMARY KEY,
  nombre TEXT NOT NULL,
  especialidad TEXT
);

CREATE TABLE modulos (
  modulo_id SERIAL PRIMARY KEY,
  nombre    TEXT NOT NULL,
  horas     INTEGER
);

CREATE TABLE bootcamps (
  bootcamp_id SERIAL PRIMARY KEY,
  nombre      TEXT NOT NULL,
  modalidad   TEXT
);

CREATE TABLE alumnos (
  alumno_id SERIAL PRIMARY KEY,
  nombre    TEXT NOT NULL
);



CREATE TABLE imparte (
  profesor_id INTEGER NOT NULL,
  modulo_id   INTEGER NOT NULL,
  rol_docente TEXT,
  PRIMARY KEY (profesor_id, modulo_id),
  FOREIGN KEY (profesor_id) REFERENCES profesores (profesor_id),
  FOREIGN KEY (modulo_id)   REFERENCES modulos (modulo_id)
);


CREATE TABLE bootcamp_modulos (
  bootcamp_id INTEGER NOT NULL,
  modulo_id   INTEGER NOT NULL,
  orden       INTEGER,
  PRIMARY KEY (bootcamp_id, modulo_id),
  FOREIGN KEY (bootcamp_id) REFERENCES bootcamps (bootcamp_id),
  FOREIGN KEY (modulo_id)   REFERENCES modulos (modulo_id)
);



CREATE TABLE matriculas (
  alumno_id       INTEGER NOT NULL,
  bootcamp_id     INTEGER NOT NULL,
  fecha_matricula DATE,
  PRIMARY KEY (alumno_id, bootcamp_id),
  FOREIGN KEY (alumno_id)   REFERENCES alumnos (alumno_id),
  FOREIGN KEY (bootcamp_id) REFERENCES bootcamps (bootcamp_id)
);
