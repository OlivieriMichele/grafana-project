-- Creazione tabella vendite di esempio
CREATE TABLE vendite (
    id SERIAL PRIMARY KEY,
    data_vendita TIMESTAMP NOT NULL,
    prodotto VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    quantita INTEGER NOT NULL,
    prezzo_unitario DECIMAL(10, 2) NOT NULL,
    totale DECIMAL(10, 2) NOT NULL,
    regione VARCHAR(50) NOT NULL
);

-- Inserimento dati di esempio
INSERT INTO vendite (data_vendita, prodotto, categoria, quantita, prezzo_unitario, totale, regione)
SELECT 
    NOW() - (random() * INTERVAL '90 days'),
    CASE (random() * 4)::int
        WHEN 0 THEN 'Laptop'
        WHEN 1 THEN 'Mouse'
        WHEN 2 THEN 'Tastiera'
        WHEN 3 THEN 'Monitor'
        ELSE 'Cuffie'
    END,
    CASE (random() * 2)::int
        WHEN 0 THEN 'Hardware'
        WHEN 1 THEN 'Accessori'
        ELSE 'Periferiche'
    END,
    (random() * 10 + 1)::int,
    (random() * 500 + 50)::decimal(10,2),
    0,
    CASE (random() * 3)::int
        WHEN 0 THEN 'Nord'
        WHEN 1 THEN 'Centro'
        WHEN 2 THEN 'Sud'
        ELSE 'Isole'
    END
FROM generate_series(1, 1000);

-- Calcolo totale
UPDATE vendite SET totale = quantita * prezzo_unitario;

-- Vista per metriche aggregate
CREATE VIEW metriche_vendite AS
SELECT 
    DATE_TRUNC('day', data_vendita) as giorno,
    categoria,
    regione,
    COUNT(*) as numero_vendite,
    SUM(quantita) as quantita_totale,
    SUM(totale) as fatturato
FROM vendite
GROUP BY DATE_TRUNC('day', data_vendita), categoria, regione;