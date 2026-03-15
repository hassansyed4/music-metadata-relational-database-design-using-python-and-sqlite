create table Genre (
	id INTEGER NOT NULL PRIMARY key AUTOINCREMENT UNIQUE,
	name TEXT
);

DROP TABLE genre;

create table Album(
	id INTEGER not NULL PRIMARY Key AUTOINCREMENT UNIQUE,
	artist_id INTEGER,
	title text
);

Drop table Album;

create table Track(
	id INTEGER NOT NULL PRIMARY key AUTOINCREMENT UNIQUE,
	title text,
	album_id integer,
	genre_id integer,
	len integer,
	rating integer,
	count integer
);

insert into Artist(name) values('AC/DC');

insert into Genre(name) values('Rock');
insert into Genre(name) values('Metal');

delete from Genre;


insert into Album(title, artist_id) values('Who Made Who',2);
insert into Album(title, artist_id) values('IV',1);


insert into Track(title, rating, len, count, 
album_id, genre_id) values('Black Dog', 5, 297, 0, 2, 1);
insert into Track(title, rating, len, count, 
album_id, genre_id) values('Stairway',5,482,0,2,1);
insert into Track(title, rating, len, count, 
album_id, genre_id) values('About to Rock',5,313,0,1,2);
insert into Track(title, rating, len, count, 
album_id, genre_id) values('Who Made Who',5,207,0,1,2);


select Artist.name as Artist_Name, Album.title as Album_Title from Album join Artist on album.artist_id = artist.id;

select Track.title as Track_Title, genre.name as Genre_Name 
FROM genre
JOIN track
on genre.id = track.genre_id;

select Track.title as Track_Title, genre.name as Genre_Name 
FROM genre
JOIN track;


SELECT Track.title, Artist.name, Album.title, Genre.name
FROM album
JOIN track JOIN artist JOIN genre 
On Artist.id = Album.artist_id and Album.id = Track.album_id and Genre.id = Track.genre_id; 
