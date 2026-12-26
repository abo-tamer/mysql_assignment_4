use joins;
------------------------------------
select distinct m.movie_id from movie_ratings;
------------------------------------------
select distinct m.title from movies m
join movie_ratings r
on m.id=r.movie_id;
------------------------------------------
select distinct m.title,m.budget from movies m
join movie_ratings r
on m.id=r.movie_id;
------------------------------------------
select distinct m.title from movies m
join movie_credits c
on m.id=c.movie_id;
------------------------------------------
select m.title,r.rating from movies m
left join movie_ratings r
on m.id=r.movie_id;
------------------------------------------
select m.title,r.rating from movies m
left join movie_ratings r
on m.id=r.movie_id 
where r.movie_id is null;
------------------------------------------
select distinct m.title,avg(r.rating) as avg_rating from movies m
left join movie_ratings r
on m.id=r.movie_id
group by m.title;
------------------------------------------
select m.id from movies m
right join movie_ratings r
on m.id=r.movie_id
union
select distinct m.id from movies m
left join movie_ratings r
on m.id=r.movie_id;
------------------------------------------
select m.id from movies m
left join movie_ratings r
on m.id=r.movie_id
where r.movie_id is null
union
select r.movie_id from movies m
right join movie_ratings r
on m.id=r.movie_id
where m.id is null;
------------------------------------------
select distinct m.id from movies m
join movie_ratings r
on m.id=r.movie_id;
------------------------------------------
select m.id from movies m
join movie_ratings r
on m.id=r.movie_id;
------------------------------------------
select title from movies 
union
select distinct user_id from movie_ratings;
------------------------------------------
SELECT m.id, m.title, COUNT(DISTINCT r.user_id)
FROM movies m
JOIN movie_ratings r ON m.id = r.movie_id
GROUP BY m.id, m.title
HAVING COUNT(DISTINCT r.user_id) > 10;
------------------------------------------
select m.title,round(avg(r.rating),2) from movies m
join movie_ratings r
on m.id=r.movie_id
group by m.title 
having round(avg(r.rating),2) > (select round(avg(rating),2) from movie_ratings);
------------------------------------------
select c.movie_id from movie_credits c
join movies m
on c.credit_id=m.id
left join movie_ratings r
on m.id=r.movie_id
where rating is null;
------------------------------------------




