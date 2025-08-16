DROP PROCEDURE IF EXISTS ListAllSubscribers;

DELIMITER $$

CREATE PROCEDURE ListAllSubscribers()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE subName VARCHAR(100);

    -- Cursor declaration
    DECLARE cur CURSOR FOR 
        SELECT SubscriberName FROM Subscribers;

    -- Handler for cursor end
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    -- Create a temporary table to store results
    CREATE TEMPORARY TABLE IF NOT EXISTS TempSubscribers (
        Name VARCHAR(100)
    );

    -- Empty it before use
    TRUNCATE TempSubscribers;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO subName;
        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        -- Insert each name into temp table
        INSERT INTO TempSubscribers(Name) VALUES (subName);
    END LOOP;

    CLOSE cur;

    -- Now return all names at once
    SELECT * FROM TempSubscribers;

END$$

DELIMITER ;