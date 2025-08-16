DROP PROCEDURE IF EXISTS PrintAllSubscribersWatchHistory;

DELIMITER $$

CREATE PROCEDURE PrintAllSubscribersWatchHistory()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_subscriber_id INT;
    DECLARE v_subscriber_name VARCHAR(100);

    -- Cursor to iterate over subscribers
    DECLARE cur CURSOR FOR 
        SELECT SubscriberID, SubscriberName FROM Subscribers;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO v_subscriber_id, v_subscriber_name;

        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        -- Print subscriber's name before their history
        SELECT CONCAT('Watch History for ', v_subscriber_name) AS Subscriber;

        -- Call the existing procedure to show their watch history
        CALL GetWatchHistoryBySubscriber(v_subscriber_id);

    END LOOP;

    CLOSE cur;
END$$

DELIMITER ;
