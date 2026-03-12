DROP DATABASE IF EXISTS festival_bd;
CREATE DATABASE festival_bd;
USE festival_bd;

CREATE TABLE Tip_Bilete (
    ID_Tip_Bilet INT PRIMARY KEY AUTO_INCREMENT,
    Denumire VARCHAR(50) NOT NULL, 
    Beneficii TEXT NOT NULL,
    Pret DECIMAL(10, 2) NOT NULL,
    CONSTRAINT chk_pret_bilet CHECK (Pret > 0)
);

CREATE TABLE Clienti (
    Cnp_Client VARCHAR(13) PRIMARY KEY,
    Nume VARCHAR(50) NOT NULL,
    Prenume VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Bilete (
    ID_Bilet INT PRIMARY KEY AUTO_INCREMENT,
    Cod_Bare VARCHAR(50) NOT NULL UNIQUE,
    Data_Achizitie DATETIME DEFAULT CURRENT_TIMESTAMP,
    Cnp_Client VARCHAR(13) NOT NULL,
    ID_Tip_Bilet INT NOT NULL,
    FOREIGN KEY (Cnp_Client) REFERENCES Clienti(Cnp_Client) ON DELETE CASCADE,
    FOREIGN KEY (ID_Tip_Bilet) REFERENCES Tip_Bilete(ID_Tip_Bilet) ON DELETE CASCADE
);

CREATE TABLE Artisti (
    ID_Artist INT PRIMARY KEY AUTO_INCREMENT,
    Pseudonim VARCHAR(100) NOT NULL,
    Gen_Muzical VARCHAR(50),
    Tara_Origine VARCHAR(50),
    Foto VARCHAR(50) DEFAULT 'img/placeholder.jpg'
);

CREATE TABLE Scene (
    ID_Scena INT PRIMARY KEY AUTO_INCREMENT,
    Nume_Scena VARCHAR(50) NOT NULL,
    Capacitate INT NOT NULL,
    Locatie_Plan VARCHAR(100),
    CONSTRAINT chk_capacitate CHECK (Capacitate > 0)
);

CREATE TABLE Reprezentatie_Spectacol (
    ID_Spectacol INT PRIMARY KEY AUTO_INCREMENT,
    Titlu VARCHAR(100) NOT NULL,
    Data_Ora DATETIME NOT NULL,
    ID_Artist INT NOT NULL,
    ID_Scena INT NULL,
    FOREIGN KEY (ID_Artist) REFERENCES Artisti(ID_Artist) ON DELETE CASCADE,
    FOREIGN KEY (ID_Scena) REFERENCES Scene(ID_Scena) ON DELETE SET NULL
);

CREATE TABLE Sponsori (
    ID_Sponsor INT PRIMARY KEY AUTO_INCREMENT,
    Nume_Companie VARCHAR(100) NOT NULL,
    Tip_Sponsorizare VARCHAR(50)
);

CREATE TABLE Buget_Cheltuieli (
    ID_Cheltuiala INT PRIMARY KEY AUTO_INCREMENT,
    Descriere VARCHAR(255) NOT NULL,
    Suma DECIMAL(15, 2) NOT NULL,
    ID_Sponsor INT NULL,
    FOREIGN KEY (ID_Sponsor) REFERENCES Sponsori(ID_Sponsor) ON DELETE SET NULL,
    CONSTRAINT chk_suma_buget CHECK (Suma > 0)
);

CREATE TABLE Staff (
    ID_Staff INT PRIMARY KEY AUTO_INCREMENT,
    Nume VARCHAR(100) NOT NULL,
    Rol VARCHAR(50),
    Departament VARCHAR(50),
    Salariu DECIMAL(10,2)
);

CREATE TABLE Echipamente (
    ID_Echipament INT PRIMARY KEY AUTO_INCREMENT,
    Denumire VARCHAR(100) NOT NULL,
    Stare VARCHAR(50) NOT NULL DEFAULT 'FUNCTIONAL'
);

CREATE TABLE Asoc_Validare_Acces (
    ID_Asoc INT PRIMARY KEY AUTO_INCREMENT,
    ID_Spectacol INT NULL,
    ID_Bilet INT NULL,
    Rating_Acordat_De_Client INT,
    FOREIGN KEY (ID_Spectacol) REFERENCES Reprezentatie_Spectacol(ID_Spectacol) ON DELETE CASCADE,
    FOREIGN KEY (ID_Bilet) REFERENCES Bilete(ID_Bilet) ON DELETE CASCADE,
    CONSTRAINT chk_rating_client CHECK (Rating_Acordat_De_Client BETWEEN 1 AND 5)
);

CREATE TABLE Asoc_Program_Lucru_Staff (
    ID_Asoc INT PRIMARY KEY AUTO_INCREMENT,
    ID_Staff INT NULL,
    ID_Spectacol INT NULL,
    Rating_Feedback_Supervizor INT,
    FOREIGN KEY (ID_Staff) REFERENCES Staff(ID_Staff) ON DELETE CASCADE,
    FOREIGN KEY (ID_Spectacol) REFERENCES Reprezentatie_Spectacol(ID_Spectacol) ON DELETE CASCADE,
    CONSTRAINT chk_rating_staff CHECK (Rating_Feedback_Supervizor BETWEEN 1 AND 10)
);

CREATE TABLE Asoc_Decontare_Costuri_Spectacol (
    ID_Asoc INT PRIMARY KEY AUTO_INCREMENT,
    ID_Spectacol INT NULL,
    ID_Cheltuiala INT NULL,
    FOREIGN KEY (ID_Spectacol) REFERENCES Reprezentatie_Spectacol(ID_Spectacol) ON DELETE CASCADE,
    FOREIGN KEY (ID_Cheltuiala) REFERENCES Buget_Cheltuieli(ID_Cheltuiala) ON DELETE CASCADE
);

CREATE TABLE Asoc_Inventar_Scena (
    ID_Asoc INT PRIMARY KEY AUTO_INCREMENT,
    ID_Scena INT NULL,
    ID_Echipament INT NULL,
    Data_Instalare DATE NOT NULL,
    FOREIGN KEY (ID_Scena) REFERENCES Scene(ID_Scena) ON DELETE CASCADE,
    FOREIGN KEY (ID_Echipament) REFERENCES Echipamente(ID_Echipament) ON DELETE CASCADE
);

INSERT INTO Tip_Bilete (Denumire, Beneficii, Pret) VALUES ('General Access', 'Acces standard 3 zile', 350.00);
INSERT INTO Tip_Bilete (Denumire, Beneficii, Pret) VALUES ('VIP Pass', 'Acces zona VIP, Prioritate', 850.00);
INSERT INTO Tip_Bilete (Denumire, Beneficii, Pret) VALUES ('Backstage Pass', 'Acces in culise + free drinks', 1500.00);

INSERT INTO Clienti (Cnp_Client, Nume, Prenume, Email) VALUES ('1950101123456', 'Popescu', 'Andrei', 'andrei.p@gmail.com');
INSERT INTO Clienti (Cnp_Client, Nume, Prenume, Email) VALUES ('2980520654321', 'Ionescu', 'Maria', 'maria.i@yahoo.com');
INSERT INTO Clienti (Cnp_Client, Nume, Prenume, Email) VALUES ('1881012987654', 'Dumitru', 'Cristian', 'cristi.d@outlook.com');
INSERT INTO Clienti (Cnp_Client, Nume, Prenume, Email) VALUES ('2920315443322', 'Stoica', 'Elena', 'elena.stoica@info.ro');
INSERT INTO Clienti (Cnp_Client, Nume, Prenume, Email) VALUES ('1900822112233', 'Muller', 'Hans', 'hans.m@international.com');
INSERT INTO Clienti (Cnp_Client, Nume, Prenume, Email) VALUES ('2950202112233', 'Enache', 'Andreea', 'andreea.e@gmail.com');
INSERT INTO Clienti (Cnp_Client, Nume, Prenume, Email) VALUES ('1850303445566', 'Vasile', 'Marian', 'vasile.m@yahoo.com');
INSERT INTO Clienti (Cnp_Client, Nume, Prenume, Email) VALUES ('2990404778899', 'Radu', 'Simona', 'simona.r@info.ro');
INSERT INTO Clienti (Cnp_Client, Nume, Prenume, Email) VALUES ('1930505223344', 'Georgescu', 'Vlad', 'vlad.g@outlook.com');
INSERT INTO Clienti (Cnp_Client, Nume, Prenume, Email) VALUES ('2870606556677', 'Stan', 'Camelia', 'cami.stan@gmail.com');

INSERT INTO Bilete (Cod_Bare, Cnp_Client, ID_Tip_Bilet) VALUES ('FEST-001', '1950101123456', 1);
INSERT INTO Bilete (Cod_Bare, Cnp_Client, ID_Tip_Bilet) VALUES ('FEST-002', '2980520654321', 2);
INSERT INTO Bilete (Cod_Bare, Cnp_Client, ID_Tip_Bilet) VALUES ('FEST-003', '1881012987654', 1);
INSERT INTO Bilete (Cod_Bare, Cnp_Client, ID_Tip_Bilet) VALUES ('FEST-004', '2920315443322', 3);
INSERT INTO Bilete (Cod_Bare, Cnp_Client, ID_Tip_Bilet) VALUES ('FEST-005', '1900822112233', 1);
INSERT INTO Bilete (Cod_Bare, Cnp_Client, ID_Tip_Bilet) VALUES ('FEST-006', '2950202112233', 2);
INSERT INTO Bilete (Cod_Bare, Cnp_Client, ID_Tip_Bilet) VALUES ('FEST-007', '1850303445566', 1);
INSERT INTO Bilete (Cod_Bare, Cnp_Client, ID_Tip_Bilet) VALUES ('FEST-008', '2990404778899', 3);
INSERT INTO Bilete (Cod_Bare, Cnp_Client, ID_Tip_Bilet) VALUES ('FEST-009', '1930505223344', 1);
INSERT INTO Bilete (Cod_Bare, Cnp_Client, ID_Tip_Bilet) VALUES ('FEST-010', '2870606556677', 2);

INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Smiley', 'Pop', 'Romania', 'img/smiley.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Inna', 'Pop', 'Romania', 'img/inna.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('David Guetta', 'Techno', 'Franta', 'img/david_guetta.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Carl Cox', 'Techno', 'UK', 'img/carl_cox.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Subcarpati', 'Folk', 'Romania', 'img/subcarpati.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Phoenix', 'Rock', 'Romania', 'img/phoenix.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Steve Aoki', 'Techno', 'USA', 'img/steve_aoki.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Theo Rose', 'Pop', 'Romania', 'img/theo_rose.jpeg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Oscar', 'Trap', 'Romania', 'img/oscar.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Antonia', 'Pop', 'Romania', 'img/antonia.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Vama', 'Rock', 'Romania', 'img/vama.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Peggy Gou', 'Techno', 'Coreea de Sud', 'img/peggy_gou.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Irina Rimes', 'Pop', 'Moldova', 'img/irina_rimes.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Solomun', 'Techno', 'Bosnia', 'img/solomun.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Delia', 'Pop', 'Romania', 'img/delia.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Zdob si Zdub', 'Folk-Rock', 'Moldova', 'img/zdob_si_zdub.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Boris Brejcha', 'Techno', 'Germania', 'img/boris_brejcha.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Ian', 'Trap', 'Romania', 'img/ian.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Cargo', 'Rock', 'Romania', 'img/cargo.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Amelie Lens', 'Techno', 'Belgia', 'img/amelie_lens.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Kendrick Lamar', 'Hip-Hop', 'USA', 'img/kendrick.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Lana Del Rey', 'Indie-Pop', 'USA', 'img/lana_del_rey.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('The Weeknd', 'R&B/Pop', 'Canada', 'img/the_weeknd.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Dua Lipa', 'Pop', 'UK', 'img/dua_lipa.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Fred Again', 'Electronic', 'UK', 'img/fred_again.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Asap Rocky', 'Hip-Hop', 'USA', 'img/asap_rocky.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Lino Golden', 'Trap', 'Romania', 'img/lino.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Coma', 'Nu-Metal', 'Romania', 'img/coma.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Rava', 'Trap', 'Romania', 'img/rava.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Gojira & Planet H', 'Dubstep/Electro', 'Romania', 'img/gojira.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Argatu', 'Electronic-Folk', 'Romania', 'img/argatu.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Macanache', 'Hip-Hop', 'Romania', 'img/macanache.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Ocs', 'Indie Rock', 'Romania', 'img/ocs.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('The Motans', 'Pop', 'Moldova', 'img/the_motans.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Gheboasa', 'Trap-Manele', 'Romania', 'img/gheboasa.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Azteca', 'Trap', 'Romania', 'img/azteca.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Connect-R', 'Pop/Hip-Hop', 'Romania', 'img/connect_r.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Feli', 'Pop/Soul', 'Romania', 'img/feli.jpg');
INSERT INTO Artisti (Pseudonim, Gen_Muzical, Tara_Origine, Foto) VALUES ('Dirty Shirt', 'Folk Metal', 'Romania', 'img/dirty_shirt.jpg');

INSERT INTO Scene (Nume_Scena, Capacitate, Locatie_Plan) VALUES ('Main Stage', 25000, 'Zona A - Nord');
INSERT INTO Scene (Nume_Scena, Capacitate, Locatie_Plan) VALUES ('Techno Bunker', 8000, 'Zona B - Est');
INSERT INTO Scene (Nume_Scena, Capacitate, Locatie_Plan) VALUES ('Forest Vibes', 4000, 'Zona C - Sud');

INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Sun is Up', '2026-08-15 19:00:00', 2, 1);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Techno Mix', '2026-08-17 23:00:00', 3, 2);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Folk Show', '2026-08-15 21:00:00', 5, 3);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('UK Madness', '2026-08-16 22:00:00', 4, 1);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Let It Rock', '2026-08-15 22:00:00', 6, 2);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Pop Night', '2026-08-18 17:00:00', 8, 3);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Techno Club', '2026-08-18 00:00:00', 7, 2);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Trap Culture', '2026-08-17 03:00:00', 9, 1);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Jameia', '2026-08-16 20:00:00', 10, 1);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Rock Classics', '2026-08-16 21:00:00', 11, 1);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Midnight Techno', '2026-08-17 22:00:00', 12, 2);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Pop Emotions', '2026-08-17 19:30:00', 13, 1);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Deep House Session', '2026-08-16 02:00:00', 14, 2);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Show Delia', '2026-08-18 21:30:00', 15, 1);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Balkan Energy', '2026-08-17 18:00:00', 16, 3);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('High-Tech Minimal', '2026-08-18 23:00:00', 17, 2);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Trap Night', '2026-08-15 20:00:00', 18, 1);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Cargo Live', '2026-08-17 22:00:00', 19, 3);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Pure Techno', '2026-08-16 00:00:00', 20, 2);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Festival Closing', '2026-08-18 23:59:00', 1, 1);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Mr. Morale Live', '2026-08-15 23:00:00', 21, 1);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Summertime Sadness', '2026-08-16 20:30:00', 22, 1);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('After Hours Show', '2026-08-17 22:30:00', 23, 1);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Future Nostalgia', '2026-08-18 21:00:00', 24, 1);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Actual Life Set', '2026-08-16 03:00:00', 25, 2);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Testing Live', '2026-08-15 22:00:00', 26, 1);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('I.E.F.U. Live', '2026-08-16 19:00:00', 27, 3);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Golea Trap Set', '2026-08-17 01:00:00', 28, 2);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Coma Light', '2026-08-15 20:00:00', 29, 3);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Rava Special', '2026-08-18 01:30:00', 30, 2);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Bass de Romania', '2026-08-16 10:00:00', 31, 2);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Culese din Cartier', '2026-08-17 19:00:00', 32, 3);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Interzis', '2026-08-15 17:30:00', 33, 3);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Indie Vibes', '2026-08-16 18:00:00', 34, 3);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Poetul de la Chisinau', '2026-08-18 19:30:00', 35, 1);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Show Jungla', '2026-08-17 02:00:00', 36, 2);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Nunti si Botezuri', '2026-08-16 00:30:00', 37, 1);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Vara nu dorm', '2026-08-18 18:00:00', 38, 1);
INSERT INTO Reprezentatie_Spectacol (Titlu, Data_Ora, ID_Artist, ID_Scena) VALUES ('Confesiune', '2026-08-17 20:00:00', 39, 3);

INSERT INTO Sponsori (Nume_Companie, Tip_Sponsorizare) VALUES ('Orange', 'Telecom');
INSERT INTO Sponsori (Nume_Companie, Tip_Sponsorizare) VALUES ('Pepsi', 'Bauturi');
INSERT INTO Sponsori (Nume_Companie, Tip_Sponsorizare) VALUES ('BT', 'Financiar');
INSERT INTO Sponsori (Nume_Companie, Tip_Sponsorizare) VALUES ('Mountain Dew', 'Bauturi');
INSERT INTO Sponsori (Nume_Companie, Tip_Sponsorizare) VALUES ('KFC', 'Mancare');
INSERT INTO Sponsori (Nume_Companie, Tip_Sponsorizare) VALUES ('Uncle John', 'Mancare');
INSERT INTO Sponsori (Nume_Companie, Tip_Sponsorizare) VALUES ('Chio', 'Mancare');
INSERT INTO Sponsori (Nume_Companie, Tip_Sponsorizare) VALUES ('Revolut', 'Financiar');
INSERT INTO Sponsori (Nume_Companie, Tip_Sponsorizare) VALUES ('Red Bull', 'Bauturi');
INSERT INTO Sponsori (Nume_Companie, Tip_Sponsorizare) VALUES ('Mastercard', 'Financiar');

INSERT INTO Buget_Cheltuieli (Descriere, Suma, ID_Sponsor) VALUES ('Cazare Artisti', 12000.00, 3);
INSERT INTO Buget_Cheltuieli (Descriere, Suma, ID_Sponsor) VALUES ('Sistem Sunet', 45000.00, 1);
INSERT INTO Buget_Cheltuieli (Descriere, Suma, ID_Sponsor) VALUES ('Securitate', 30000.00, NULL);
INSERT INTO Buget_Cheltuieli (Descriere, Suma, ID_Sponsor) VALUES ('Mancare Staff', 25000.00, 5);
INSERT INTO Buget_Cheltuieli (Descriere, Suma, ID_Sponsor) VALUES ('Bautura Artisti', 18000.00, 2);
INSERT INTO Buget_Cheltuieli (Descriere, Suma, ID_Sponsor) VALUES ('Modernizare Backstage', 68000.00, 8);
INSERT INTO Buget_Cheltuieli (Descriere, Suma, ID_Sponsor) VALUES ('Transport Echipament', 5000.00, 1);
INSERT INTO Buget_Cheltuieli (Descriere, Suma, ID_Sponsor) VALUES ('Marketing Online', 15000.00, 7);
INSERT INTO Buget_Cheltuieli (Descriere, Suma, ID_Sponsor) VALUES ('Servicii Salubritate', 12000.00, NULL);
INSERT INTO Buget_Cheltuieli (Descriere, Suma, ID_Sponsor) VALUES ('Decoratiuni Scene', 9000.00, 10);

INSERT INTO Staff (Nume, Rol, Departament, Salariu) VALUES ('Popa Ion', 'Manager Scena', 'Productie', 6500);
INSERT INTO Staff (Nume, Rol, Departament, Salariu) VALUES ('Miron Alin', 'Inginer Sunet', 'Tehnic', 8400);
INSERT INTO Staff (Nume, Rol, Departament, Salariu) VALUES ('Gheorghe Dan', 'Agent Paza', 'Securitate', 4800);
INSERT INTO Staff (Nume, Rol, Departament, Salariu) VALUES ('Tataru Angelica', 'Inginer Proiectant', 'Productie', 6500);
INSERT INTO Staff (Nume, Rol, Departament, Salariu) VALUES ('Lupascu Dorel', 'Agent Paza', 'Securitate', 4800);
INSERT INTO Staff (Nume, Rol, Departament, Salariu) VALUES ('Apostolu Maria', 'Agent Paza', 'Securitate', 4800);
INSERT INTO Staff (Nume, Rol, Departament, Salariu) VALUES ('Enache Florin', 'Tehnician Lumini', 'Tehnic', 7200);
INSERT INTO Staff (Nume, Rol, Departament, Salariu) VALUES ('Stoica Raluca', 'Coordonator Voluntari', 'Resurse Umane', 5500);
INSERT INTO Staff (Nume, Rol, Departament, Salariu) VALUES ('Matei Cristian', 'Responsabil Logistica', 'Productie', 6000);
INSERT INTO Staff (Nume, Rol, Departament, Salariu) VALUES ('Radu Elena', 'Specialist PR', 'Marketing', 6800);
INSERT INTO Staff (Nume, Rol, Departament, Salariu) VALUES ('Dumitru Viorel', 'Sofer Artist', 'Logistica', 4500);

INSERT INTO Echipamente (Denumire, Stare) VALUES ('Subwoofer', 'FUNCTIONAL');
INSERT INTO Echipamente (Denumire, Stare) VALUES ('Mixer Digital', 'FUNCTIONAL');
INSERT INTO Echipamente (Denumire, Stare) VALUES ('Proiector 4K', 'FUNCTIONAL');
INSERT INTO Echipamente (Denumire, Stare) VALUES ('Sistem Line Array', 'FUNCTIONAL');
INSERT INTO Echipamente (Denumire, Stare) VALUES ('Console Lumini DMX', 'FUNCTIONAL');
INSERT INTO Echipamente (Denumire, Stare) VALUES ('Ecran LED Outdoor', 'DEFECT');
INSERT INTO Echipamente (Denumire, Stare) VALUES ('Masina de Fum Grea', 'FUNCTIONAL');
INSERT INTO Echipamente (Denumire, Stare) VALUES ('Microfon Wireless Shure', 'FUNCTIONAL');
INSERT INTO Echipamente (Denumire, Stare) VALUES ('Generator Curent 100kVA', 'DEFECT');
INSERT INTO Echipamente (Denumire, Stare) VALUES ('Laptop DJ', 'FUNCTIONAL');
INSERT INTO Echipamente (Denumire, Stare) VALUES ('Casti Monitorizare', 'FUNCTIONAL');
INSERT INTO Echipamente (Denumire, Stare) VALUES ('Masina de Baloane', 'FUNCTIONAL');
INSERT INTO Echipamente (Denumire, Stare) VALUES ('Scanner Laser RGB', 'FUNCTIONAL');
INSERT INTO Echipamente (Denumire, Stare) VALUES ('Stroboscop Puternic', 'FUNCTIONAL');
INSERT INTO Echipamente (Denumire, Stare) VALUES ('Cabluri XLR Set', 'FUNCTIONAL');

INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (1, 1, '2025-07-10');
INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (1, 3, '2025-07-10');
INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (2, 2, '2025-07-11');
INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (1, 4, '2026-07-10');
INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (2, 5, '2026-07-11');
INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (2, 6, '2026-07-11');
INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (3, 7, '2026-07-12');
INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (3, 8, '2026-07-12');
INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (3, 9, '2026-07-12');
INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (1, 10, '2026-07-13');
INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (2, 11, '2026-07-13');
INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (3, 12, '2026-07-14');
INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (1, 13, '2026-07-14');
INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (1, 14, '2026-07-14');
INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (2, 15, '2026-07-15');
INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (1, 5, '2026-07-10');
INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (2, 7, '2026-07-11');
INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (3, 5, '2026-07-14');
INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (3, 1, '2026-07-15');
INSERT INTO Asoc_Inventar_Scena (ID_Scena, ID_Echipament, Data_Instalare) VALUES (2, 8, '2026-07-15');

INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (1, 1, 5);
INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (2, 2, 5);
INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (3, 3, 4);
INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (4, 4, 5);
INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (5, 5, 3);
INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (6, 6, 5);
INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (7, 7, 4);
INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (8, 8, 5);
INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (9, 9, 2);
INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (1, 10, 4);
INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (2, 3, 5);
INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (3, 1, 4);
INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (4, 2, 3);
INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (5, 6, 5);
INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (6, 7, 4);
INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (7, 8, 5);
INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (8, 9, 4);
INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (9, 10, 5);
INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (1, 5, 4);
INSERT INTO Asoc_Validare_Acces (ID_Spectacol, ID_Bilet, Rating_Acordat_De_Client) VALUES (2, 8, 3);

INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (1, 3, 10);
INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (2, 3, 9);
INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (3, 2, 8);
INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (4, 1, 9);
INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (5, 1, 8);
INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (6, 2, 7);
INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (7, 4, 10);
INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (8, 5, 9);
INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (9, 6, 8);
INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (10, 7, 9);
INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (11, 8, 10);
INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (1, 9, 8);
INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (2, 1, 9);
INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (3, 4, 7);
INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (4, 5, 10);
INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (5, 6, 9);
INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (6, 7, 8);
INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (7, 8, 9);
INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (8, 9, 10);
INSERT INTO Asoc_Program_Lucru_Staff (ID_Staff, ID_Spectacol, Rating_Feedback_Supervizor) VALUES (9, 2, 8);

INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (1, 1);
INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (1, 2);
INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (2, 3);
INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (2, 4);
INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (3, 5);
INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (3, 6);
INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (4, 7);
INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (4, 8);
INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (5, 9);
INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (5, 10);
INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (6, 1);
INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (6, 2);
INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (7, 3);
INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (7, 4);
INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (8, 5);
INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (8, 6);
INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (9, 7);
INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (9, 8);
INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (1, 9);
INSERT INTO Asoc_Decontare_Costuri_Spectacol (ID_Spectacol, ID_Cheltuiala) VALUES (2, 10);

COMMIT;