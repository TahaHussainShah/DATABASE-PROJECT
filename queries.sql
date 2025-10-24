-- Query# 01 : Mutual Friends between User 1 and User 5
SELECT DISTINCT u.UserID, u.Username
FROM Users102_495 u
JOIN Friendships f1 
    ON (
        (f1.RequesterID = 1 AND f1.AddresseeID = u.UserID) OR
        (f1.AddresseeID = 1 AND f1.RequesterID = u.UserID)
    )
    AND f1.Status = 'accepted'
JOIN Friendships f2 
    ON (
        (f2.RequesterID = 5 AND f2.AddresseeID = u.UserID) OR
        (f2.AddresseeID = 5 AND f2.RequesterID = u.UserID)
    )
    AND f2.Status = 'accepted'
WHERE u.UserID NOT IN (1, 5);

-- Query# 02 :Unseen Notifications for User 1
SELECT * FROM Notifications WHERE RecipientID = 1 AND IsSeen = 0;

-- Query# 03 : Top 3 Most Liked Posts
SELECT TOP 3 p.PostID, p.Content, u.Username AS Author, COUNT(l.LikeID) AS TotalLikes
FROM Posts p
JOIN Users u ON p.UserID = u.UserID
LEFT JOIN Likes l ON p.PostID = l.PostID
GROUP BY p.PostID, p.Content, u.Username
ORDER BY TotalLikes DESC;

-- Query# 04 :Comments on Post ID 3
SELECT c.CommentID, u.Username, c.Content, c.CreatedAt
FROM Comments c
JOIN Users u ON c.UserID = u.UserID
WHERE c.PostID = 3;

-- Query# 05 :Users with Most Interactions
WITH InteractionCounts AS (
    SELECT 
        u.UserID, u.Username,
        (SELECT COUNT(*) FROM Posts WHERE UserID = u.UserID) +
        (SELECT COUNT(*) FROM Likes WHERE UserID = u.UserID) +
        (SELECT COUNT(*) FROM Comments WHERE UserID = u.UserID) +
        (SELECT COUNT(*) FROM Friendships WHERE (RequesterID = u.UserID OR AddresseeID = u.UserID) AND Status = 'accepted')
        AS TotalInteractions
    FROM Users u
)
SELECT TOP 5 * FROM InteractionCounts ORDER BY TotalInteractions DESC;

