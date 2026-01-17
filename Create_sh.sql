create table if not exists Genres (
	genre_id SERIAL primary key,
	name varchar(60) not null
);
create table if not exists Performers (
	performer_id SERIAL primary key,
	fullname varchar(60) not null
);
create table if not exists GenrePerformer (
	primary key(genre_id, performer_id),
	genre_id integer references Genres (genre_id) on delete cascade,
	performer_id integer references Performers (performer_id) on delete cascade
);
create table if not exists Albums (
	album_id SERIAL primary key,
	title varchar(120) not null,
	year varchar(10) not null
);
create table if not exists PerformerAlbum (
	primary key(performer_id, album_id),
	performer_id integer references Performers (performer_id) on delete cascade,
	album_id integer references Albums (album_id) on delete cascade
);
create table if not exists Tracks (
	track_id SERIAL primary key,
	title varchar(120) not null,
	duration integer not null,
	album_id integer references Albums (album_id)
);
create table if not exists Collections (
	collection_id SERIAL primary key,
	title varchar(120) not null,
	release_year varchar(10) not null
);
create table if not exists TrackCollection (
	primary key(track_id, collection_id),
	track_id integer references Tracks (track_id) on delete cascade,
	collection_id integer references Collections (collection_id) on delete cascade
);