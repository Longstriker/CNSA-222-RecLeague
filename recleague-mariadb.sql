CREATE TABLE player (
  playerID INT AUTO_INCREMENT PRIMARY KEY,
  playerFirstName VARCHAR(255) NOT NULL,
  playerLastName VARCHAR(255) NOT NULL,
  playerDoB DATE,
  playerPosition VARCHAR(40),
  playerWeight DECIMAL(6,2),
  playerHeight DECIMAL(3,2),
  playerEmailAddress VARCHAR(255) UNIQUE,
  playerPhone VARCHAR(10) UNIQUE
);

CREATE TABLE team (
  teamID INT AUTO_INCREMENT PRIMARY KEY,
  teamName VARCHAR(50) UNIQUE NOT NULL,
  teamcaptainID INT NOT NULL,
  teamcocaptainID INT,
  FOREIGN KEY (teamcaptainID) REFERENCES player(playerID),
  FOREIGN KEY (teamcocaptainID) REFERENCES player(playerID)
);

CREATE TABLE membership (
  membershipID INT AUTO_INCREMENT PRIMARY KEY,
  playerID INT NOT NULL,
  teamID INT NOT NULL,
  FOREIGN KEY (playerID) REFERENCES player(playerID),
  FOREIGN KEY (teamID) REFERENCES team(teamID),
  playerJoinDate DATE
);

CREATE TABLE games (
  gameID INT AUTO_INCREMENT PRIMARY KEY,
  gameLocation VARCHAR(255) NOT NULL,
  gameDateTime DATETIME NOT NULL,
  team1ID INT NOT NULL,
  team2ID INT NOT NULL,
  FOREIGN KEY (team1ID) REFERENCES team(teamID),
  FOREIGN KEY (team2ID) REFERENCES team(teamID),
  team1Score INT NOT NULL,
  team2Score INT NOT NULL,
  gameOutcome VARCHAR(255) NOT NULL
);

INSERT INTO player(playerfirstname, playerlastname, playerdob, playerposition, playerweight, playerheight, playeremailaddress, playerphone)
VALUES
  ('Caleb','Mercer','1998-03-14','Quarterback', 244, 6.5,'cmercer@stevenscollege.edu','3829471056'),
  ('Dominic','Shaw','2001-07-22','Running Back',237, 6.25,'dshaw@stevenscollege.edu','7193846205'),
  ('Elias','Monroe','1999-11-05','Quarterback', 236, 6.42,'emonroe@stevenscollege.edu','6048123975'),
  ('Griffin','Tate','2003-01-30','Running Back', 236, 6.00,'gtate@stevenscollege.edu','8359201746'),
  ('Julian','Maddox','2000-06-18','Quarterback', 235, 6.42,'jmaddox@stevenscollege.edu','2904751836'),
  ('Leo','Everett','1997-09-09','Running Back', 235, 6.08,'leverett@stevenscollege.edu','4781209365'),
  ('Miles','Vaugn','2004-12-03','Quarterback', 231, 5.75,'mvaugh@stevenscollege.edu','5638092174'),
  ('Theo','Ramsey','2002-04-27','Running Back', 230, 5.98,'tramsey@stevenscollege.edu','8013947562');

INSERT INTO team(teamname, teamcaptainID, teamcocaptainID)
VALUES
  ('Eagles', 1, 2),
  ('Ravens', 3, 4),
  ('Falcons', 5, 6),
  ('Seahawks', 7, 8);

INSERT INTO membership (playerID, teamID, playerJoinDate)
VALUES
  (1, 1,'2025-09-25'),
  (2, 1,'2025-09-25'),
  (3, 2,'2025-09-25'),
  (4, 2,'2025-09-25'),
  (5, 3,'2025-09-25'),
  (6, 3,'2025-09-25'),
  (7, 4,'2025-09-25'),
  (8, 4,'2025-09-25');

INSERT INTO games (gameLocation, gameDateTime, team1ID, team2ID, team1Score, team2Score, gameOutcome)
VALUES
  ('MAC Gym','2025-09-24 8:00:00', 1, 2, 56, 0,'Eagles Win'),
  ('MAC Gym','2025-09-24 10:00:00', 3, 4, 45, 64,'Seahawks Win');