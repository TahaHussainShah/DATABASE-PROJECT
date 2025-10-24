-- Indexes for Users Table
CREATE UNIQUE NONCLUSTERED INDEX IX_Users_Username ON Users (Username);
CREATE UNIQUE NONCLUSTERED INDEX IX_Users_Email ON Users (Email);

-- Indexes for Posts Table
CREATE NONCLUSTERED INDEX IX_Posts_UserID ON Posts (UserID);
CREATE NONCLUSTERED INDEX IX_Posts_CreatedAt ON Posts (CreatedAt DESC);

-- Indexes for Comments Table
CREATE NONCLUSTERED INDEX IX_Comments_PostID ON Comments (PostID);
CREATE NONCLUSTERED INDEX IX_Comments_UserID ON Comments (UserID);

-- Indexes for Likes Table
CREATE NONCLUSTERED INDEX IX_Likes_PostID ON Likes (PostID);
CREATE NONCLUSTERED INDEX IX_Likes_UserID ON Likes (UserID);

-- Indexes for Friendships Table
CREATE NONCLUSTERED INDEX IX_Friendships_RequesterAddressee ON Friendships (RequesterID, AddresseeID);
CREATE NONCLUSTERED INDEX IX_Friendships_AddresseeRequester ON Friendships (AddresseeID, RequesterID);
CREATE NONCLUSTERED INDEX IX_Friendships_Status ON Friendships (Status);

-- Indexes for Notifications Table
CREATE NONCLUSTERED INDEX IX_Notifications_RecipientID ON Notifications (RecipientID);
CREATE NONCLUSTERED INDEX IX_Notifications_RecipientID_IsSeen ON Notifications (RecipientID, IsSeen);
