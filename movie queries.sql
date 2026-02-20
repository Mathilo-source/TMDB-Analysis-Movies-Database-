-- Who won the Oscar for “Actor in a Leading Role” in 2015?
select a.actor_name
from actors a
join oscars o  
on o.name=a.actor_name
where award="Actor in a Leading Role" and year=2015 and winner=1.0;

-- What query will produce the ten oldest movies in the database?
SELECT * 
FROM movies 
WHERE release_date IS NOT NULL 
ORDER BY release_date ASC LIMIT 10

-- How many unique awards are there in the Oscars table?
select count(distinct award)
FROM oscars

-- How many movies are there that contain the word “Spider” within their title?
select count(movie_id)
from movies
where title like "%Spider%"

-- How many movies are there that are both in the "Thriller" genre and contain the word “love” anywhere in the keywords?
select count(distinct m.movie_id)
from movies m
join genremap gm 
on m.movie_id=gm.movie_id
join genres g
on gm.genre_id=g.genre_id
join keywordmap km
on m.movie_id=km.movie_id
join keywords k
on k.keyword_id=km.keyword_id
where genre_name like "%Thriller%" and keyword_name like "%love%"

-- How many movies are there that were released between 1 August 2006 ('2006-08-01') and 1 October 2009 ('2009-10-01') that have a popularity score of more than 40 and a budget of less than 50 000 000?
 select count(distinct movie_id)
 from movies m
 where (release_date between "2006-08-01" and "2009-10-01") and 
 (popularity > 40) and
 (budget < 50000000)
 
 -- How many unique characters has "Vin Diesel" played so far in the database?
 select count(distinct m.movie_id)
 from movies m
 join casts c
 on m.movie_id=c.movie_id
 join actors a
 on c.actor_id=a.actor_id
 where a.actor_name="Vin Diesel"
 
 -- What are the genres of the movie “The Royal Tenenbaums”?
 select g.genre_name
 from genres g
 join genremap gm
 on g.genre_id=gm.genre_id
 join movies m
 on m.movie_id=gm.movie_id
 where m.title="The Royal Tenenbaums"
 
 -- What are the three production companies that have the highest movie popularity score on average, as recorded
-- within the database?
select production_company_name,
avg(m.popularity) as pop
from productioncompanies pc
join productioncompanymap pcm
on pc.production_company_id=pcm.production_company_id
join movies m
on pcm.movie_id=m.movie_id
group by production_company_name
order by pop desc limit 3

-- How many female actors (i.e. gender = 1) have a name that starts with the letter "N"?
select count(a.actor_id)
from actors a
where a.gender =1 and a.actor_name like "N%"

-- Which genre has, on average, the lowest movie popularity score?
 select g.genre_name,avg(m.popularity) as min_popularity
 from genres g
 join genremap gm
 on gm.genre_id=g.genre_id
 join movies m
 on m.movie_id=gm.movie_id
 group by g.genre_name
 order by min_popularity asc limit 1
 
 -- Which award category has the highest number of actor nominations (actors can be male or female)?
-- (Hint Oscars.name contains both actors names and film names)
SELECT o.award,
       COUNT(o.name) AS nomination_count
FROM oscars o
WHERE o.award LIKE '%Actor%'
   OR o.award LIKE '%Actress%'
GROUP BY o.award
ORDER BY nomination_count DESC
LIMIT 1;

-- For all of the entries in the Oscars table before 1934, the year is stored differently than in all the subsequent
-- years. E.g the year would be saved as “1932/1933” instead of just “1933” (the second indicated year). Which of
-- consistent throughout the entire table (second indicated year only shown)?
 UPDATE Oscars SET year = substr(year,-4)
 
 -- DStv will be having a special week dedicated to the actor Alan Rickman. Which of the following queries would
-- create a new view that shows the titles, release dates, taglines, and overviews of all movies that Alan Rickman
-- has played in?
CREATE VIEW Alan_Rickman_Movies AS
SELECT title, release_date, tagline,
overview 
FROM movies 
LEFT JOIN casts
ON casts.movie_id = movies.movie_id
Left JOIN actors 
ON casts.actor_id = actors.actor_id
WHERE actors.actor_name = 'Alan Rickman'

 
 
 
 
 
