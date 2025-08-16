DROP PROCEDURE IF EXISTS AddSubscriberIfNotExists;

DELIMITER $$

CREATE PROCEDURE AddSubscriberIfNotExists(IN subName VARCHAR(100))
BEGIN
    -- Only insert if subscriber name does not exist
    IF NOT EXISTS (
        SELECT 1 
        FROM Subscribers 
        WHERE LOWER(SubscriberName) = LOWER(subName)
    ) THEN
        INSERT INTO Subscribers (SubscriberName, SubscriptionDate)
        VALUES (subName, CURDATE());
    END IF;
END$$

DELIMITER ;
