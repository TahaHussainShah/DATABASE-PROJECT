-- Create Database
CREATE DATABASE ConnectSphere;

-- 1. Users Table
CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    Username VARCHAR(50) UNIQUE NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Password NVARCHAR(255) NOT NULL,
    Bio NVARCHAR(500),
    ProfileImageURL VARCHAR(255),
    UpdatedAt DATETIME DEFAULT GETDATE()
);

-- 2. Posts Table
CREATE TABLE Posts (
    PostID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL FOREIGN KEY REFERENCES Users(UserID),
    Content NVARCHAR(MAX) NOT NULL,
    ImageURL NVARCHAR(500),
    CreatedAt DATETIME DEFAULT GETDATE()
);

-- 3. Comments Table
CREATE TABLE Comments (
    CommentID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL FOREIGN KEY REFERENCES Users(UserID),
    PostID INT NOT NULL FOREIGN KEY REFERENCES Posts(PostID),
    Content NVARCHAR(500) NOT NULL,
    CreatedAt DATETIME DEFAULT GETDATE()
);

-- 4. Likes Table
CREATE TABLE Likes (
    LikeID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL FOREIGN KEY REFERENCES Users(UserID),
    PostID INT NOT NULL FOREIGN KEY REFERENCES Posts(PostID),
    CreatedAt DATETIME DEFAULT GETDATE(),
    CONSTRAINT UQ_UserPostLike UNIQUE (UserID, PostID)
);

-- 5. Friendships Table
CREATE TABLE Friendships (
    FriendshipID INT IDENTITY(1,1) PRIMARY KEY,
    RequesterID INT NOT NULL FOREIGN KEY REFERENCES Users(UserID),
    AddresseeID INT NOT NULL FOREIGN KEY REFERENCES Users(UserID),
    Status VARCHAR(10) NOT NULL CHECK (Status IN ('pending', 'accepted', 'rejected')),
    AcceptedAt DATETIME,
    CONSTRAINT UQ_FriendshipPair UNIQUE (RequesterID, AddresseeID),
    CONSTRAINT CK_SelfFriendship CHECK (RequesterID != AddresseeID)
);

-- 6. Notifications Table
CREATE TABLE Notifications (
    NotificationID INT IDENTITY(1,1) PRIMARY KEY,
    RecipientID INT NOT NULL FOREIGN KEY REFERENCES Users(UserID),
    EventType VARCHAR(50) NOT NULL,
    Message NVARCHAR(255) NOT NULL,
    IsSeen BIT DEFAULT 0 NOT NULL,
    SourceID INT
);

