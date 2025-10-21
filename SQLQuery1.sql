CREATE DATABASE İMDb;
USE IMDb;

CREATE TABLE Directors 
(
    DirectorID INT PRIMARY KEY AUTO_INCREMENT,
    DirectorName VARCHAR(100) NOT NULL
);
 
 CREATE TABLE Actors 
 (
    ActorID INT PRIMARY KEY AUTO_INCREMENT,
    ActorName VARCHAR(100) NOT NULL
);

CREATE TABLE Genres 
(
    GenreID INT PRIMARY KEY AUTO_INCREMENT,
    GenreName VARCHAR(50) NOT NULL
);

CREATE TABLE Movies 
(
    MovieID INT PRIMARY KEY AUTO_INCREMENT,
    MovieName VARCHAR(150) NOT NULL,
    ImdbPoint DECIMAL(3,1) NOT NULL,
    Duration INT,  -- dəqiqə ilə
    GenreID INT,
    DirectorID INT,
    ActorID INT,
    FOREIGN KEY (GenreID) REFERENCES Genres(GenreID),
    FOREIGN KEY (DirectorID) REFERENCES Directors(DirectorID),
    FOREIGN KEY (ActorID) REFERENCES Actors(ActorID)
);

INSERT INTO Genres (GenreName) VALUES
('Action'), ('Drama'), ('Comedy'), ('Sci-Fi'), ('Adventure');
 
 INSERT INTO Directors (DirectorName) VALUES
('Christopher Nolan'), ('Quentin Tarantino'), ('James Cameron'), ('Steven Spielberg');\

INSERT INTO Actors (ActorName) VALUES
('Leonardo DiCaprio'), ('Brad Pitt'), ('Tom Cruise'), ('Matt Damon');

INSERT INTO Movies (MovieName, ImdbPoint, Duration, GenreID, DirectorID, ActorID) VALUES
('Inception', 8.8, 148, 4, 1, 1),
('Titanic', 7.9, 195, 2, 3, 1),
('Fight Club', 8.8, 139, 2, 2, 2),
('Interstellar', 8.6, 169, 4, 1, 4),
('The Martian', 8.0, 144, 5, 4, 4),
('Django Unchained', 8.4, 165, 1, 2, 2),
('Tenet', 7.5, 150, 1, 1, 3),
('Avatar', 7.8, 162, 5, 3, 3);


SELECT 
    m.MovieName,
    m.ImdbPoint,
    g.GenreName,
    d.DirectorName,
    a.ActorName
FROM Movies m
JOIN Genres g ON m.GenreID = g.GenreID
JOIN Directors d ON m.DirectorID = d.DirectorID
JOIN Actors a ON m.ActorID = a.ActorID
WHERE m.ImdbPoint > 6;


SELECT 
    m.MovieName,
    m.ImdbPoint,
    g.GenreName
FROM Movies m
JOIN Genres g ON m.GenreID = g.GenreID
WHERE g.GenreName LIKE '%a%';


SELECT 
    m.MovieName,
    m.ImdbPoint,
    m.Duration,
    g.GenreName
FROM Movies m
JOIN Genres g ON m.GenreID = g.GenreID
WHERE LENGTH(m.MovieName) > 10
  AND m.MovieName LIKE '%t';


SELECT 
    m.MovieName,
    m.ImdbPoint,
    g.GenreName,
    d.DirectorName,
    a.ActorName
FROM Movies m
JOIN Genres g ON m.GenreID = g.GenreID
JOIN Directors d ON m.DirectorID = d.DirectorID
JON Actors a ON m.ActorID = a.ActorID
WHERE m.ImdbPoint > (SELECT AVG(ImdbPoint) FROM Movies)
ORDER BY m.ImdbPoint DESC;