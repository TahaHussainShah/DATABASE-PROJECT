-- Users
INSERT INTO Users (Username, Email, Password, Bio, ProfileImageURL) VALUES
('ZaraK', 'zara.khan@domain.com', 'z@r@12345', 'Nature lover and traveler.', NULL),
('HamzaM', 'hamza.malik@domain.com', 'h@mz@pass', 'Full stack web developer.', NULL),
('AlinaR', 'alina.riaz@domain.com', 'a1in@456', 'Photography is life.', 'http://img.com/alina.jpg'),
('OmarT', 'omar.tariq@domain.com', 'om@r1987', 'Love reading and writing.', 'http://img.com/omar.png'),
('SanaQ', 'sana.qureshi@domain.com', 's@n@9876', 'Fitness coach and dancer.', NULL),
('BilalK', 'bilal.k@domain.com', 'b1l@lpass', 'Crypto enthusiast.', NULL),
('HiraL', 'hira.latif@domain.com', 'hir@1010', 'Teacher and learner.', NULL),
('UsmanJ', 'usman.j@domain.com', 'usm@2024', 'Backend engineer.', NULL),
('MehakS', 'mehak.saeed@domain.com', 'meh@2024', 'Cat mom & coder.', NULL),
('FahadY', 'fahad.yousaf@domain.com', 'f@h@dpw', 'Travel vlogger.', 'http://img.com/fahad.jpg');

-- Posts
INSERT INTO Posts (UserID, Content, ImageURL) VALUES
(1, 'Watching the sunset from Margalla Hills. Beautiful evening!', NULL),
(2, 'Just launched my first app on the Play Store!', NULL),
(3, 'Captured this bird mid-flight. Check out the shot!', 'http://img.com/bird.jpg'),
(4, 'Reading "Atomic Habits" again. So powerful.', NULL),
(5, '5K run completed today. Feeling pumped!', NULL),
(6, 'Bitcoin is dipping again. Thoughts?', NULL),
(7, 'My students surprised me today. So touched.', NULL),
(8, 'Finally fixed that annoying bug in my API.', NULL),
(9, 'Made a new React portfolio site. Feedback?', NULL),
(10, 'Just uploaded my new travel vlog to YouTube!', NULL);

-- Comments
INSERT INTO Comments (UserID, PostID, Content) VALUES
(2, 1, 'Amazing view!'),
(3, 1, 'Love Margalla hills!'),
(1, 2, 'Congrats on the app!'),
(4, 3, 'That bird pic is epic!'),
(5, 4, 'Atomic Habits is a game changer!'),
(6, 5, 'Wow 5K! Great job!'),
(7, 6, 'Crypto market is wild.'),
(8, 7, 'How sweet!'),
(9, 8, 'Debugging is love!'),
(10, 9, 'Looks clean and modern!');

-- Likes
INSERT INTO Likes (UserID, PostID) VALUES
(1, 3), (2, 3), (3, 3), (4, 3), (5, 3),
(6, 4), (7, 4), (8, 4), (1, 5), (2, 5),
(3, 6), (4, 6), (5, 6), (6, 6), (7, 7),
(8, 8), (9, 9), (10, 10);

-- Friendships
INSERT INTO Friendships (RequesterID, AddresseeID, Status, AcceptedAt) VALUES
(1, 2, 'accepted', GETDATE()),
(3, 4, 'pending', NULL),
(5, 6, 'accepted', GETDATE()),
(2, 3, 'pending', NULL),
(7, 8, 'accepted', GETDATE()),
(1, 5, 'accepted', GETDATE());

-- Notifications
INSERT INTO Notifications (RecipientID, EventType, SourceID, Message, IsSeen) VALUES
(1, 'friend_request', 3, 'AlinaR sent you a friend request.', 0),
(2, 'post_like', 1, 'ZaraK liked your post.', 0),
(3, 'post_comment', 2, 'HamzaM commented on your post.', 0),
(5, 'friend_accepted', 1, 'ZaraK accepted your friend request.', 1),
(6, 'post_like', 4, 'OmarT liked your post.', 0);

