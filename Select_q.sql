--Название и продолжительность самого длительного трека.
--Название треков, продолжительность которых не менее 3,5 минут.
--Названия сборников, вышедших в период с 2018 по 2020 год включительно.
--Исполнители, чьё имя состоит из одного слова.
--Название треков, которые содержат слово «мой» или «my».

select title, duration
from tracks
order by duration desc
limit 1;

select title, duration
from tracks
where duration > 210;

select title
from collections
where release_year between '2018' and '2020';

select fullname
from performers
where fullname not like '% %';

select title
from tracks 
where lower(title) like '%my%'
	or lower(title) like '%мой%';

--Количество исполнителей в каждом жанре.
--Количество треков, вошедших в альбомы 2019–2020 годов.
--Средняя продолжительность треков по каждому альбому.
--Все исполнители, которые не выпустили альбомы в 2020 году.
--Названия сборников, в которых присутствует конкретный исполнитель (выберите его сами).

select g.name, count(gp.performer_id) as quantity
from genres g 
left join genreperformer gp on g.genre_id = gp.genre_id 
group by g.name 
order by quantity desc;

select a.title, count(t.track_id) as quantity
from albums a 
left join tracks t on a.album_id = t.album_id
where a.year between '2019' and '2020'
group by a.album_id, a.title
order by quantity desc;

select a.title, avg(t.duration) as average
from albums a 
left join tracks t on a.album_id = t.album_id 
group by a.album_id, a.title
order by average desc;

select p.fullname
from performers p 
left join performeralbum pa on p.performer_id = pa.performer_id
left join albums a on pa.album_id = a.album_id 
where a.year not like '%2020%';

select distinct c.title 
from collections c 
join trackcollection tc on c.collection_id = tc.collection_id
join tracks t on tc.track_id = t.track_id
join albums a on t.album_id = a.album_id 
join performeralbum pa on a.album_id = pa.album_id 
join performers p on pa.performer_id = p.performer_id 
where p.fullname = 'Black Pink';

--Названия альбомов, в которых присутствуют исполнители более чем одного жанра.
--Наименования треков, которые не входят в сборники.
--Исполнитель или исполнители, написавшие самый короткий по продолжительности трек, — теоретически таких треков может быть несколько.
--Названия альбомов, содержащих наименьшее количество треков.

select distinct a.title
from albums a 
left join performeralbum pa on a.album_id = pa.album_id
where pa.performer_id in (
	select gp.performer_id 
	from genreperformer gp
	group by gp.performer_id 
	having count(gp.genre_id) > 1
);

select t.title 
from tracks t
where t.track_id not in (
	select distinct track_id 
	from trackcollection
	where track_id is not null
);

select distinct p.fullname 
from performers p 
join performeralbum pa on p.performer_id = pa.performer_id
join albums a on pa.album_id = a.album_id
join tracks t on a.album_id = t.album_id
where t.duration = (
	select min(duration) 
	from tracks
);

select distinct a.title
from albums a 
left join tracks t on a.album_id = t.album_id
group by a.album_id, a.title 
having count(t.track_id) = (
    select min(total)
    from (
    	select count(t2.track_id) as total 
    	from albums a2 
    	left join tracks t2 on a2.album_id = t2.album_id
    	group by a2.album_id 
    )
);