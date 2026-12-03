USE Emberlights_DB;

CREATE TABLE IF NOT EXISTS Albums (
    albumID     INT     PRIMARY KEY     AUTO_INCREMENT  NOT NULL,
    albumName   VARCHAR(100)                            NOT NULL,
    artistName  VARCHAR(60)                             NOT NULL,
    creationDate    DATE                                NOT NULL    DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Genres (
    genreID     INT         PRIMARY KEY AUTO_INCREMENT  NOT NULL,
    genreName   VARCHAR(50)                             NOT NULL
);

CREATE TABLE IF NOT EXISTS Songs (
    songID          INT     PRIMARY KEY     AUTO_INCREMENT  NOT NULL,
    songName        VARCHAR(100)                            NOT NULL,
    genreID         INT                                     NOT NULL,
    songDuration    TIME                                    NOT NULL    CHECK (songDuration > '00:00:00'),
    albumID         INT                                     NOT NULL,

    CONSTRAINT fk_songs_genre
        FOREIGN KEY (genreID)
        REFERENCES  Genres(genreID)
        ON DELETE   RESTRICT,
    CONSTRAINT      fk_songs_albums
        FOREIGN KEY (albumID)
        REFERENCES  Albums(albumID)
        ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS Playlists (
    playlistID      INT     PRIMARY KEY     AUTO_INCREMENT  NOT NULL,
    playlistName    VARCHAR(50)                             NOT NULL,
    genreID         INT                                     NOT NULL,
    creationTime    DATETIME                                NOT NULL    DEFAULT CURRENT_TIMESTAMP,
    numberSongs     TINYINT NOT NULL                                    DEFAULT 10                  CHECK (numberSongs >= 0),

    CONSTRAINT fk_playlists_genre
        FOREIGN KEY (genreID)
        REFERENCES Genres(genreID)
        ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS PlaylistSongs (
    playlistID  INT     NOT NULL,
    songID      INT     NOT NULL,

    primary key (playlistID, songID),
    CONSTRAINT fk_playlistsongs_playlists
        FOREIGN KEY (playlistID)
        REFERENCES Playlists(playlistID)
        ON DELETE RESTRICT,
    CONSTRAINT fk_playlistsongs_songs
        FOREIGN KEY (songID)
        REFERENCES Songs(songID)
        ON DELETE RESTRICT
);

INSERT INTO Genres (genreName) VALUES
    ( 'Rock' ),          -- 1
    ( 'Pop' ),           -- 2
    ( 'Metal' ),         -- 3
    ( 'Folk' ),          -- 4
    ( 'Indie Rock' );    -- 5

INSERT INTO Albums (albumName, artistName, creationDate) VALUES
    ( 'Frontiers',                                 'Journey',              '1983-02-22'),
    ( 'Bones in the Ocean',                        'The Longest Johns',    '2013-01-01'),
    ( 'Master of Puppets',                         'Metallica',            '1986-03-03'),
    ( 'True Colors',                               'Cyndi Lauper',         '1986-10-14'),
    ( 'Greatest Hits',                             'Journey',              '1988-01-01'),
    ( 'Ride the Lightning',                        'Metallica',            '1984-07-27'),
    ( 'She''s So Unusual',                         'Cyndi Lauper',         '1983-10-14'),
    ( 'Smoke & Oakum',                             'The Longest Johns',    '2022-01-28'),
    ( 'I Let It In and It Took Everything',        'Loathe',               '2020-02-07'),
    ( 'Polka''s Not Dead',                         'The Dreadnoughts',     '2010-10-01'),
    ( 'Dispose',                                   'The Plot In You',      '2018-02-16'),
    ( 'Nevermind',                                 'Nirvana',              '1991-09-24'),
    ( 'Back in Black',                             'AC/DC',                '1980-07-25'),
    ( 'Abbey Road',                                'The Beatles',          '1969-09-26'),
    ( 'Purple Rain',                               'Prince',               '1984-06-25'),
    ( 'The Dark Side of the Moon',                 'Pink Floyd',           '1973-03-01'),
    ( 'Blood on the Tracks',                       'Bob Dylan',            '1975-01-20'),
    ( 'Is This It',                                'The Strokes',          '2001-07-30'),
    ( 'Man''s Best Friend',                        'Sabrina Carpenter',    '2025-08-29'),  -- 19
    ( 'Mayhem',                                    'Lady Gaga',            '2025-03-07'),  -- 20
    ( 'The Life of a Showgirl',                    'Taylor Swift',         '2025-10-03'),  -- 21
    ( 'Getting Killed',                            'Geese',                '2025-09-26'),  -- 22
    ( 'moisturizer',                               'Wet Leg',              '2025-07-11'),  -- 23
    ( 'Bleeds',                                    'Wednesday',            '2025-09-19');  -- 24

INSERT INTO Songs (songName, genreID, songDuration, albumID) VALUES
    ('Separate Ways (Worlds Apart)',    1, '00:05:27', 1),
    ('Bones in the Ocean',              4, '00:03:42', 2),
    ('Master of Puppets',               3, '00:08:35', 3),
    ('True Colors',                     2, '00:03:47', 4),
    ('Faithfully',                      1, '00:04:27', 1),
    ('Send Her My Love',                1, '00:03:55', 1),
    ('Wellerman',                       4, '00:02:47', 2),
    ('Santiana',                        4, '00:02:51', 2),
    ('Battery',                         3, '00:05:12', 3),
    ('Welcome Home (Sanitarium)',       3, '00:06:27', 3),
    ('Change of Heart',                 2, '00:04:22', 4),
    ('What''s Going On',                2, '00:04:39', 4),
    ('Don''t Stop Believin''',          1, '00:04:11', 5),
    ('Any Way You Want It',             1, '00:03:22', 5),
    ('Wheel in the Sky',                1, '00:04:12', 5),
    ('Fade to Black',                   3, '00:06:57', 6),
    ('For Whom the Bell Tolls',         3, '00:05:09', 6),
    ('Creeping Death',                  3, '00:06:36', 6),
    ('Girls Just Want to Have Fun',     2, '00:03:58', 7),
    ('Time After Time',                 2, '00:04:01', 7),
    ('Hard Times Come Again No More',   4, '00:03:40', 8),
    ('The Workers Song',                4, '00:02:58', 8),

    -- Album 9: I Let It In and It Took Everything (Loathe)
    ('Aggressive Evolution',            3, '00:03:15', 9),
    ('Broken Vision Rhythm',            3, '00:03:30', 9),
    ('Two-Way Mirror',                  3, '00:03:45', 9),
    ('Is It Really You?',               3, '00:03:55', 9),
    ('Gored',                           3, '00:03:55', 9),
    ('A Sad Cartoon',                   3, '00:05:15', 9),
    ('I Let It In and It Took Everything...', 3, '00:05:20', 9),

    -- Album 10: Polka's Not Dead (The Dreadnoughts)
    ('Cider Road',                      4, '00:02:41', 10),
    ('Polka Never Dies',                4, '00:02:45', 10),
    ('Gintlemen''s Club',               4, '00:03:05', 10),
    ('Randy Dandy-Oh',                  4, '00:02:50', 10),
    ('Goblin Humppa',                   4, '00:02:40', 10),

    -- Album 11: Dispose (The Plot In You)
    ('Rigged',                          1, '00:04:20', 11),
    ('Not Just Breathing',              1, '00:03:53', 11),
    ('One Last Time',                   1, '00:03:19', 11),
    ('I Always Wanted to Leave',        1, '00:03:18', 11),
    ('Feel Nothing',                    1, '00:03:36', 11),
    ('Happy',                           1, '00:01:01', 11),
    ('The One You Loved',               1, '00:03:25', 11),

    -- Album 12: Nevermind (Nirvana)
    ('Smells Like Teen Spirit',         1, '00:05:01', 12),
    ('Come as You Are',                 1, '00:03:38', 12),
    ('Lithium',                         1, '00:04:17', 12),
    ('In Bloom',                        1, '00:04:14', 12),

    -- Album 13: Back in Black (AC/DC)
    ('Hells Bells',                     1, '00:05:12', 13),
    ('Shoot to Thrill',                 1, '00:05:17', 13),
    ('Back in Black',                   1, '00:04:15', 13),
    ('You Shook Me All Night Long',     1, '00:03:30', 13),

    -- Album 14: Abbey Road (The Beatles)
    ('Come Together',                   1, '00:04:20', 14),
    ('Something',                       1, '00:03:03', 14),
    ('Octopus''s Garden',               1, '00:02:51', 14),
    ('Here Comes the Sun',              1, '00:03:05', 14),

    -- Album 15: Purple Rain (Prince)
    ('Let''s Go Crazy',                 2, '00:04:39', 15),
    ('Take Me with U',                  2, '00:03:54', 15),
    ('When Doves Cry',                  2, '00:05:52', 15),
    ('Purple Rain',                     2, '00:08:41', 15),

    -- Album 16: The Dark Side of the Moon (Pink Floyd)
    ('Breathe (In the Air)',            1, '00:02:43', 16),
    ('Time',                            1, '00:06:53', 16),
    ('Money',                           1, '00:06:23', 16),
    ('Us and Them',                     1, '00:07:49', 16),
    ('Brain Damage',                    1, '00:03:50', 16),

    -- Album 17: Blood on the Tracks (Bob Dylan)
    ('Tangled Up in Blue',              4, '00:05:41', 17),
    ('Simple Twist of Fate',            4, '00:04:19', 17),
    ('Idiot Wind',                      4, '00:07:48', 17),
    ('Shelter from the Storm',          4, '00:04:58', 17),

    -- Album 18: Is This It (The Strokes)
    ('Last Nite',                       5, '00:03:13', 18),
    ('Someday',                         5, '00:03:07', 18),
    ('Hard to Explain',                 5, '00:03:47', 18),
    ('The Modern Age',                  5, '00:03:32', 18),
    ('Is This It',                      5, '00:02:36', 18),

        -- Album 19: Man's Best Friend (Pop)
    ('Manchild',                        2, '00:03:33', 19),
    ('Tears',                           2, '00:02:40', 19),
    ('My Man on Willpower',             2, '00:03:17', 19),
    ('Sugar Talking',                   2, '00:03:03', 19),
    ('We Almost Broke Up Again Last Night', 2, '00:03:23', 19),
    ('Nobody''s Son',                   2, '00:03:02', 19),

    -- Album 20: Mayhem (Pop)
    ('Disease',                         2, '00:03:49', 20),
    ('Abracadabra',                     2, '00:03:44', 20),
    ('Garden of Eden',                  2, '00:03:25', 20),
    ('Perfect Celebrity',               2, '00:03:20', 20),
    ('Vanish Into You',                 2, '00:03:57', 20),
    ('Die With a Smile',                2, '00:04:11', 20),

    -- Album 21: The Life of a Showgirl (Pop)
    ('The Fate of Ophelia',             2, '00:03:46', 21),
    ('Elizabeth Taylor',                2, '00:03:28', 21),
    ('Opalite',                         2, '00:03:55', 21),
    ('Father Figure',                   2, '00:03:22', 21),
    ('Eldest Daughter',                 2, '00:03:46', 21),
    ('The Life of a Showgirl',          2, '00:04:01', 21),

    -- Album 22: Getting Killed (Indie Rock)
    ('Trinidad',                        5, '00:03:44', 22),
    ('Cobra',                           5, '00:03:05', 22),
    ('Husbands',                        5, '00:04:08', 22),
    ('Getting Killed',                  5, '00:04:44', 22),
    ('Islands of Men',                  5, '00:03:40', 22),
    ('Taxes',                           5, '00:03:20', 22),

    -- Album 23: moisturizer (Indie Rock)
    ('CPR',                             5, '00:03:04', 23),
    ('liquidize',                       5, '00:03:15', 23),
    ('catch these fists',               5, '00:03:03', 23),
    ('davina mccall',                   5, '00:03:20', 23),
    ('mangetout',                       5, '00:03:30', 23),

    -- Album 24: Bleeds (Indie Rock)
    ('Reality TV Argument Bleeds',      5, '00:03:02', 24),
    ('Townies',                         5, '00:03:15', 24),
    ('Wound Up Here (By Holdin On)',    5, '00:03:28', 24),
    ('Elderberry Wine',                 5, '00:03:35', 24),
    ('Bitter Everyday',                 5, '00:04:00', 24),
    ('Gary''s II',                      5, '00:02:35', 24);

-- INSERT INTO Playlists (playlistName, genreID, numberSongs) VALUES 
--     ('Ultimate Rock Mix',       1, 9),
--     ('Late Night Pop Beats',    2, 6),
--     ('Heavy Metal Thunder',     3, 8),
--     ('Folk & Sea Harmonies',    4, 5);

-- INSERT INTO PlaylistSongs (playlistID, songID) VALUES 
--     -- Ultimate Rock Mix (Playlist 1) -> 9 Songs
--     (1, 1),  -- Separate Ways (Worlds Apart)
--     (1, 5),  -- Faithfully
--     (1, 6),  -- Send Her My Love
--     (1, 13), -- Don't Stop Believin'
--     (1, 14), -- Any Way You Want It
--     (1, 15), -- Wheel in the Sky
--     (1, 23), -- Go Your Own Way
--     (1, 24), -- Dreams
--     (1, 25), -- The Chain
--     (2, 4),  -- True Colors
--     (2, 11), -- Change of Heart
--     (2, 12), -- What's Going On
--     (2, 19), -- Girls Just Want to Have Fun
--     (2, 20), -- Time After Time
--     (2, 26), -- Billie Jean
--     (3, 3),  -- Master of Puppets
--     (3, 9),  -- Battery
--     (3, 10), -- Welcome Home (Sanitarium)
--     (3, 16), -- Fade to Black
--     (3, 17), -- For Whom the Bell Tolls
--     (3, 29), -- Paranoid
--     (3, 30), -- Iron Man
--     (3, 31), -- War Pigs
--     (4, 2),  -- Bones in the Ocean
--     (4, 7),  -- Wellerman
--     (4, 8),  -- Santiana
--     (4, 21), -- Hard Times Come Again No More
--     (4, 22); -- The Workers Song
