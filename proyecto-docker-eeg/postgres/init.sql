-- Crear la tabla para los datos crudos
CREATE TABLE eeg_raw (
    AF3 FLOAT, F7 FLOAT, F3 FLOAT, FC5 FLOAT, T7 FLOAT, P7 FLOAT,
    O1 FLOAT, O2 FLOAT, P8 FLOAT, T8 FLOAT, FC6 FLOAT,
    F4 FLOAT, F8 FLOAT, AF4 FLOAT, Intencion INT
);

-- Cargar los datos del CSV (Intención 0)
COPY eeg_raw(AF3, F7, F3, FC5, T7, P7, O1, O2, P8, T8, FC6, F4, F8, AF4, Intencion)
FROM '/docker-entrypoint-initdb.d/CerrarMano.csv'
DELIMITER ','
CSV;

-- Cargar los datos del CSV (Intención 1)
COPY eeg_raw(AF3, F7, F3, FC5, T7, P7, O1, O2, P8, T8, FC6, F4, F8, AF4, Intencion)
FROM '/docker-entrypoint-initdb.d/AbrirMano.csv'
DELIMITER ','
CSV;

-- Crear tablas vacías para los resultados (opcional pero buena idea)
CREATE TABLE pca_results (
    pca_1 FLOAT,
    pca_2 FLOAT,
    intencion INT
);

CREATE TABLE confusion_matrix_data (
    y_true INT,
    y_pred INT
);