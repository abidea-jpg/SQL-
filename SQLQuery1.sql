CREATE DATABASE İmdb;
USE Imdb;

CREATE TABLE Movies(
Id INT PRIMARY KEY IDENTITY,
Name NVARCHAR(100),
Imdb DECIMAL(3,1),
Duration INT 
);

CREATE TABLE Actors (
Id INT PRIMARY KEY IDENTITY,
Name NVARCHAR(100)
);

CREATE TABLE Directors ( 
Id INT PRIMARY KEY IDENTITY,
Name NVARCHAR(100)
);

CREATE TABLE Genres ( 
Id INT PRIMARY KEY IDENTITY,
Name NVARCHAR(100)
);

CREATE TABLE MovireActors ( 
MovieId INT,
ActorId INT,
PRIMARY KEY (MovieId, ActorId),
FOREIGN KEY (MovieId) REFERENCES Movies(Id),
FOREIGN KEY (ActorId) REFERENCES Actors(Id)
);

CREATE TABLE MovireActors ( 
MovieId INT,
DirectorId INT,
PRIMARY KEY (MovieId, DirectorId), 
FOREIGN KEY (MovieId) REFERENCES Movies(id)
FOREIGN KEY (DirectorId) REFERENCES Directors(Id)
);

CREATE TABLE MovieGenres (
    GenreId INT NOT NULL,
    MovieId INT NOT NULL,
    FOREIGN KEY (GenreId) REFERENCES Genres(Id),
    FOREIGN KEY (MovieId) REFERENCES Movies(Id),
    PRIMARY KEY (GenreId, MovieId)
);

INSERT INTO Actors (Name) VALUES
('Tom Hanks'), ('Leonardo DiCaprio'), ('Morgan Freeman');

INSERT INTO Directors (Name) VALUES
('Steven Spielberg'), ('Christopher Nolan');

INSERT INTO Genres (Name) VALUES
('Drama'), ('Action'), ('Comedy');

INSERT INTO Movies (Name) VALUES
('Inception'), ('Forrest Gump'), ('The Dark Knight');

INSERT INTO MovieActors (ActorId, MovieId) VALUES
(2, 1), -- Leonardo → Inception
(1, 2), -- Tom Hanks → Forrest Gump
(3, 3); -- Morgan Freeman → The Dark Knight

INSERT INTO MovieDirectors (DirectorId, MovieId) VALUES
(2, 1), -- Nolan → Inception
(1, 2), -- Spielberg → Forrest Gump
(2, 3); -- Nolan → The Dark Knight

INSERT INTO MovieGenres (GenreId, MovieId) VALUES
(1, 2), -- Drama → Forrest Gump
(2, 3), -- Action → The Dark Knight
(2, 1); -- Action → Inception
