This project consists of creating Stored Procedures on a database and calling the procedures to retrieve the results.
Database consists of 3 tables:
1. Shows
2. Subscribers
3. WatchHistory
-----------------------------------------------------------------------------------------
Schema is as follows:
CREATE TABLE Shows (
  ShowID INT PRIMARY KEY AUTO_INCREMENT,
  Title VARCHAR(100),
  Genre VARCHAR(50),
  ReleaseYear INT
);
-----------------------------------------------------------------------------------------
CREATE TABLE Subscribers (
  SubscriberID INT PRIMARY KEY AUTO_INCREMENT,
  SubscriberName VARCHAR(100) UNIQUE,
  SubscriptionDate DATE
);
-----------------------------------------------------------------------------------------
CREATE TABLE WatchHistory (
  HistoryID INT PRIMARY KEY AUTO_INCREMENT,
  ShowID INT,
  SubscriberID INT,
  WatchTime INT, -- Duration in minutes
  FOREIGN KEY (ShowID) REFERENCES Shows(ShowID),
  FOREIGN KEY (SubscriberID) REFERENCES Subscribers(SubscriberID)
);
-----------------------------------------------------------------------------------------
-- Insert Sample Data
INSERT INTO Shows (ShowID, Title, Genre, ReleaseYear) VALUES
(1, 'Stranger Things', 'Sci-Fi', 2016),
(2, 'The Crown', 'Drama', 2016),
(3, 'The Witcher', 'Fantasy', 2019);
-----------------------------------------------------------------------------------------
INSERT INTO Subscribers (SubscriberID, SubscriberName,
SubscriptionDate) VALUES
(1, 'Emily Clark', '2023-01-10'),
(2, 'Chris Adams', '2023-02-15'),
(3, 'Jordan Smith', '2023-03-05');
-----------------------------------------------------------------------------------------
INSERT INTO WatchHistory (HistoryID, SubscriberID, ShowID,
WatchTime) VALUES
(1, 1, 1, 100),
(2, 1, 2, 10),
(3, 2, 1, 20),
(4, 2, 2, 40),
(5, 2, 3, 10),
(6, 3, 2, 10),
(7, 3, 1, 10);

------------------------------------------------------------------------------------------
This project is divided into 5 parts one for each Stored Procedure:
1. ListAllSubscribers():
Uses a cursor to iterate through all subscribers and print their names.
Query: CALL ListAllSubscribers();
Sample Output: 
+---------------+
| SubscriberName|
+---------------+
| Emily Clark   |
| Chris Adams   |
| Jordan Smith  |
+---------------+
-----------------------------------------------------------------------------------------
2. GetWatchHistoryBySubscriber(IN sub_id INT):
Returns all shows watched by a subscriber along with watch time.
Query: CALL GetWatchHistoryBySubscriber(1);
Sample Output:
+------------------+-----------+
| ShowTitle        | WatchTime |
+------------------+-----------+
| Stranger Things  | 100       |
| The Crown        | 10        |
+------------------+-----------+
-----------------------------------------------------------------------------------------
3. AddSubscriberIfNotExists(IN subName VARCHAR(100)):
Adds a new subscriber with auto incremented SubscriberId and curdate() if they don’t already exist.
Query: CALL AddSubscriberIfNotExists('Michael Scott');
       CALL AddSubscriberIfNotExists('Emily Clark'); -- already exists, does nothing
-----------------------------------------------------------------------------------------
4. SendWatchTimeReport():
Uses a cursor to iterate through all subscribers and internally calls GetWatchHistoryBySubscriber() for each, only if they have watch history.
Query: CALL SendWatchTimeReport();
Output: Multiple result sets in MySQL Workbench (one per subscriber with history).
-----------------------------------------------------------------------------------------
5. PrintAllSubscribersWatchHistory():
Uses a cursor to loop through each subscriber and prints their name, then calls GetWatchHistoryBySubscriber() to show their history.
Query: CALL PrintAllSubscribersWatchHistory();
Output: Multiple result sets, each starting with a label.
-----------------------------------------------------------------------------------------
How to Use:
1. Import the schema and sample data into MySQL.
2. Create the stored procedures (drop first if they exist).
3. Call the procedures as shown above.
4. Use SHOW PROCEDURE STATUS WHERE Db='<database_name>'; to list all procedures.

Author:
Madha Manish
Repository:
Git:  https://github.com/ManishMjason/OTT_database_stored_procedures.git
