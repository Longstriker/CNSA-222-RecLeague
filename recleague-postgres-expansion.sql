ALTER TABLE team
ADD Wins INT default 0,
ADD Losses INT default 0;

CREATE OR REPLACE FUNCTION recordUpdate()
  RETURNS TRIGGER
  LANGUAGE PLPGSQL
AS $$
BEGIN
  IF NEW.team1score > NEW.team2score THEN
    UPDATE team
    SET wins = wins + 1
    WHERE teamid = NEW.team1id;
    
    UPDATE team 
    SET losses = losses + 1
    WHERE teamid = NEW.team2id;
  
  ELSIF NEW.team1score < NEW.team2score THEN
    UPDATE team
    set wins = wins + 1
    where teamid = NEW.team2id;
    
    UPDATE team
    SET losses = losses + 1
    where teamid = NEW.team1id;
  END IF;
  
  RETURN NEW;
END;
$$;

CREATE TRIGGER updateTeamRecord
AFTER INSERT ON games 
FOR EACH ROW
EXECUTE FUNCTION recordUpdate();

INSERT INTO 
games (gamelocation, gamedatetime, team1id, team2id, team1score, team2score, gameoutcome)
VALUES 
('MAC GYM', '2025-10-02 14:00:00', 1, 2, 1005, 0, 'Eagles Win'),
('MAC GYM', '2025-10-02 16:00:00', 3, 4, 24, 21, 'Falcons Win'),
('MAC GYM', '2025-10-04 14:00:00', 1, 4, 105, 0, 'Eagles Win'),
('MAC GYM', '2025-10-04 16:00:00', 2, 3, 24, 21, 'Ravens Win');
('MAC GYM', '2025-10-06 14:00:00', 3, 1, 14, 40, 'Eagles Win'),
('MAC GYM', '2025-10-06 16:00:00', 2, 4, 24, 27, 'Seahawks Win'),
('MAC GYM', '2025-10-08 14:00:00', 4, 1, 3, 27, 'Eagles Win'),
('MAC GYM', '2025-10-08 16:00:00', 2, 3, 20, 17, 'Ravens Win');