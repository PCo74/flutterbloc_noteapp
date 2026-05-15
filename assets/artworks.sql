CREATE TABLE IF NOT EXISTS domains(
    domainId    INTEGER PRIMARY KEY AUTOINCREMENT,
    domainName  TEXT
);

CREATE TABLE IF NOT EXISTS artworks(
    artworkId  INTEGER PRIMARY KEY AUTOINCREMENT,
    title   TEXT,
    author  TEXT,
    release    INTEGER,
    content TEXT,
    link    TEXT,
    domainId INTEGER,
    FOREIGN KEY (domainId) REFERENCES domains(domainId)
);

