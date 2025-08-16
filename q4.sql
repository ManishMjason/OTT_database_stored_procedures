DROP PROCEDURE IF EXISTS SendWatchTimeReport;

DELIMITER $$

CREATE PROCEDURE SendWatchTimeReport()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_subscriber_id INT;

    -- Cursor for all subscribers
    DECLARE cur CURSOR FOR 
        SELECT SubscriberID FROM Subscribers;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO v_subscriber_id;

        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        -- Check if this subscriber has any watch history
        IF EXISTS (SELECT 1 FROM WatchHistory WHERE SubscriberID = v_subscriber_id) THEN
            -- Call the existing procedure
            CALL GetWatchHistoryBySubscriber(v_subscriber_id);
        END IF;

    END LOOP;

    CLOSE cur;
END$$

DELIMITER ;
