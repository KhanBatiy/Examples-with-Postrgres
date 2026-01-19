-- Очистка таблиц (если нужно выполнять заново)
DELETE FROM trackcollection;
DELETE FROM tracks;
DELETE FROM performeralbum;
DELETE FROM genreperformer;
DELETE FROM collections;
DELETE FROM albums;
DELETE FROM performers;
DELETE FROM genres;


INSERT INTO genres (genre_id, name)
VALUES
    (1, 'KPOP'),
    (2, 'RNB'),
    (3, 'ROCK'),
    (4, 'POP'),
    (5, 'HIP-HOP');

INSERT INTO performers (performer_id, fullname)
VALUES
    (1, 'Black Pink'),
    (2, 'Beyonce'),
    (3, 'Bon Jovi'),
    (4, 'Пугачева'),
    (5, 'Lady Gaga'),
    (6, 'Eminem'),
    (7, 'Imagine Dragons');

INSERT INTO albums (album_id, title, year)
VALUES
    (1, 'Born Pink', 2022),
    (2, 'Yes!', 1998),
    (3, 'Runaway', 2019),
    (4, 'Naughty Girl', 2004),
    (5, 'Chromatica', 2020),
    (6, 'The Eminem Show', 2002),
    (7, 'Night Visions', 2012),
    (8, 'Multi-Genre Album', 2023);

INSERT INTO collections (collection_id, title, release_year)
VALUES
    (1, 'KPOP IDOLS', 2025),
    (2, 'ROCK 80s', 1989),
    (3, 'Megahits 90s', 1993),
    (4, 'RNB collection vol.2', 2005),
    (5, 'Empty Collection', 2020);

INSERT INTO genreperformer (genre_id, performer_id)
VALUES
    (1, 1),     -- Black Pink - KPOP
    (2, 2),     -- Beyonce - RNB
    (3, 3),     -- Bon Jovi - ROCK
    (4, 4),     -- Пугачева - POP
    (4, 5),     -- Lady Gaga - POP
    (5, 6),     -- Eminem - HIP-HOP
    (3, 7),     -- Imagine Dragons - ROCK
    (4, 7),     -- Imagine Dragons - POP
    (1, 7),     -- Imagine Dragons - KPOP
    (2, 5),     -- Lady Gaga - RNB
    (4, 2);     -- Beyonce - POP

INSERT INTO performeralbum (performer_id, album_id)
VALUES
    (1, 1),     -- Black Pink - Born Pink
    (2, 4),     -- Beyonce - Naughty Girl
    (3, 3),     -- Bon Jovi - Runaway
    (4, 2),     -- Пугачева - Yes!
    (5, 5),     -- Lady Gaga - Chromatica
    (6, 6),     -- Eminem - The Eminem Show
    (7, 7),     -- Imagine Dragons - Night Visions
    (7, 8),     -- Imagine Dragons - Multi-Genre Album
    (2, 8),     -- Beyonce - Multi-Genre Album
    (5, 8);     -- Lady Gaga - Multi-Genre Album

INSERT INTO tracks (track_id, title, duration, album_id)
VALUES
    (1, 'Pink Venom', 187, 1),       -- Black Pink
    (2, 'Good-Bye!', 180, 2),        -- Пугачева
    (3, 'Runaway', 144, 3),          -- Bon Jovi
    (4, 'My Telephone', 222, 4),     -- Beyonce
    (5, 'Shut Down', 176, 1),        -- Black Pink
    (6, 'Jump', 177, 1),             -- Black Pink
    (7, 'Rain On Me', 182, 5),       -- Lady Gaga
    (8, 'Without Me', 290, 6),       -- Eminem
    (9, 'Radioactive', 187, 7),      -- Imagine Dragons
    (10, 'Demons', 177, 7),          -- Imagine Dragons
    (11, 'Shortest Track', 60, 8),   -- Самый короткий трек
    (12, 'Another Short', 60, 8),    -- Еще один короткий трек такой же длины
    (13, 'Not in Collection', 200, 8), -- Трек не в сборнике
    (14, 'Alone Track', 150, 7),     -- Еще один трек для альбома с мин. кол-вом
    (15, 'Only One Track', 180, 6);  -- Трек для проверки минимального альбома

INSERT INTO tracks (track_id, title, duration)
VALUES
    (16, 'myself', 150),
    (17, 'by myself', 152),
    (18, 'bemy self', 154),
    (19, 'myself by', 156),
    (20, 'by myself by', 200),
    (21, 'beemy', 201),
    (22, 'premyne', 211);

INSERT INTO trackcollection (track_id, collection_id)
VALUES
    (1, 1),     -- Pink Venom в KPOP IDOLS
    (3, 2),     -- Runaway в ROCK 80s
    (4, 4),     -- My Telephone в RNB collection
    (2, 3),     -- Good-Bye! в Megahits 90s
    (6, 1),     -- Jump в KPOP IDOLS
    (5, 1),     -- Shut Down в KPOP IDOLS
    (7, 4),     -- Rain On Me в RNB collection
    (8, 3),     -- Without Me в Megahits 90s
    (9, 2),     -- Radioactive в ROCK 80s
    (10, 2),    -- Demons в ROCK 80s
    (11, 1),    -- Shortest Track в KPOP IDOLS
    (12, 3),    -- Another Short в Megahits 90s
    (15, 4);    -- Only One Track в RNB collection
    -- Трек 13 'Not in Collection' НЕ добавлен в сборники
    -- Трек 14 'Alone Track' НЕ добавлен в сборники