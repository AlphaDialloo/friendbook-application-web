CREATE TABLE Membres (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    NomUtilisateur NVARCHAR(50) NOT NULL UNIQUE,
    MotDePasse NVARCHAR(64) NOT NULL,
    Sexe NVARCHAR(10),
    CategorieAge NVARCHAR(20),
    GroupeEthnique NVARCHAR(50),
    Raison NVARCHAR(200),
    DateInscription DATETIME DEFAULT GETDATE()
);

