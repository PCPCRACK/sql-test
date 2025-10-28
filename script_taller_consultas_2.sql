-- SQL IN
-- punto 1
select nom from comunidad 
where ca_id 
in (
    select ca_id 
    from municipio
    where poblacio2003 >= 300000 
    and	poblacio2001 >= 300000 
    and  poblacio1996 >= 300000 
    and	poblacio1991 >= 300000 );

-- punto 2
select nom from comunidad 
where ca_id 
in (
    select ca_id 
    from municipio
    where 1000 <= superficie <= 3000 );

-- punto 3
select nom from comunidad 
where ca_id 
in (
    select ca_id 
    from municipio
    where nom LIKE '%X' );

-- punto 4
select distinct c.nom
from comunidad c
join municipio m
on c.ca_id = m.ca_id
where m.nom 
like '%x';

-- SQL HAVING.
-- punto 1
select c.nom, count(m.ca_id)
from comunidad c
join municipio m
on c.ca_id = m.ca_id
group by c.nom
having count (m.ca_id) >= 1000;
-- punto 2
select c.nom, avg(superficie)
from comunidad c
join municipio m
on c.ca_id=m.ca_id
group by c.nom
having  500 <= count(m.ca_id) and count(m.ca_id) <= 1000;

-- punto 3
select c.nom, sum(poblacio2003)/sum(superficie) as Densidad
from comunidad c
join municipio m
on c.ca_id = m.ca_id
group by c.nom
having sum(poblacio2003)/sum(superficie) >= 1000;



-- SQL UPDATE.
-- punto 1
create table municipio2
(
	m_id integer(4),
	nom varchar(70),
	poblacio2003 integer(7),
	poblacio2001 integer(7),
	poblacio1996 integer(7),
	poblacio1991 integer(7),
	superficie integer,
	ca_id integer(2)	
);

INSERT INTO municipio2 (m_id, nom, poblacio2003, poblacio2001, poblacio1996, poblacio1991, superficie, ca_id)
SELECT m_id, nom, poblacio2003, poblacio2001, poblacio1996, poblacio1991, superficie, ca_id FROM municipio;

select * from municipio2

-- punto 2
update municipio2 
set poblacio1996 = 0 
where nom like 'a%';

select nom, poblacio1996 
from municipio2;

-- punto 3
update municipio2
set superficie = superficie/2
where poblacio2003 >= 1000;

-- punto 4
create table municipio_cat 
(
	m_id integer(4),
	nom varchar(70),
	poblacio2003 integer(7),
	poblacio2001 integer(7),
	poblacio1996 integer(7),
	poblacio1991 integer(7),
	superficie integer,
	ca_id integer(2)	
);

insert into municipio_cat (m_id, nom, poblacio2003, poblacio2001, poblacio1996, poblacio1991, superficie, ca_id)
select m_id, nom, poblacio2003, poblacio2001, poblacio1996, poblacio1991, superficie, ca_id 
from municipio2 
where ca_id = 9;

select * 
from municipio_cat;

-- SQL DELETE.
-- punto 1
delete from municipio2 
where m_id = 776;

select * 
from municipio2 
where ca_id = 2;


-- punto 2
delete from municipio2
where poblacio2003 = 0;

select * 
from municipio2 
where poblacio2003 = 0;


-- SQL SAVE DERIVATE DATA.
-- punto 1
create table comunidad2
(
	ca_id integer(2),
	nom varchar(50)
);

INSERT INTO comunidad2 (ca_id,nom)
SELECT ca_id,nom 
FROM comunidad;

ALTER TABLE comunidad2 ADD poblacion INTEGER;
ALTER TABLE comunidad2 ADD superficie INTEGER;

UPDATE comunidad2
SET 
  poblacion = (
    SELECT SUM(m.poblacio2003)
    FROM municipio m
    WHERE m.ca_id = comunidad2.ca_id
  ),
  superficie = (
    SELECT SUM(m.superficie)
    FROM municipio m
    WHERE m.ca_id = comunidad2.ca_id
  );


