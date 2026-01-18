
-- 1.	Total de clientes activos
select 
	count(1) clientes_activos 
from customer
where active = 1;



-- 2.	Total de clientes activos
select 
	c.city,
	count(1) cant_clientes
from customer a
inner join address b on b.address_id = a.address_id 
inner join city c on c.city_id =b.city_id
group by c.city
order by cant_clientes desc;



-- 3.	Promedio de clientes por país
select 
	d.country,
	count(a.customer_id) cant_clientes,
	avg(count(a.customer_id)) OVER () AS promedio_clientes_por_pais
from customer a
inner join address b on b.address_id = a.address_id 
inner join city c on c.city_id =b.city_id
inner join country d on d.country_id =c.country_id 
group by d.country
order by cant_clientes  desc;



--4.	Clientes con más rentas realizadas
select 
	c.customer_id,
	concat(c.first_name,' ',c.last_name) nombre,
	count(r.rental_id) rentas_realizadas
from  rental r 
inner join customer c  on c.customer_id =r.customer_id 
group by c.customer_id,concat(c.first_name,' ',c.last_name)
order by rentas_realizadas desc;




--5.	Total de películas disponibles en inventario

select
    f.title as pelicula,
    count(i.inventory_id) as cantidad_disponible
from inventory i
inner join film f on i.film_id = f.film_id
group by f.title
order by cantidad_disponible desc;





--6.	Cantidad de películas por categoría
select 
	ca.name 				categoria,
	count(i.inventory_id) 	cantidad_disponible
from  inventory i 
inner join film f on i.film_id = f.film_id 
inner join film_category fc on fc.film_id  = f.film_id 
inner join category ca on ca.category_id = fc.category_id 
group by ca.name
order by cantidad_disponible desc;



--7.	Duración promedio de películas por categoría
select 
	ca.name 			categoria,
	avg(f.length ) 		promedio_duracion
from film f 
inner join film_category fc on fc.film_id  = f.film_id 
inner join category ca on ca.category_id = fc.category_id 
group by ca.name
order by promedio_duracion desc;




--8.	Clasificación más común de las películas
select 
	f.rating ,
	count(f.rating) cantidad_peliculas
from film f 
group by f.rating 
order by cantidad_peliculas desc;



--9.	Cantidad total de copias en inventario
select 
	count(i.inventory_id) total_copias
from inventory i ;


--10.	Películas más rentadas
select 
	f.film_id,
	f.title 			pelicula,
	count(r.rental_id)	cantidad_renta
from rental r 
inner join inventory i on i.inventory_id = r.inventory_id 
inner join film f  on f.film_id = i.film_id 
group by f.film_id,f.title
order by cantidad_renta desc;


--11.	Promedio de días de alquiler por película
select 
	f.film_id,
	f.title 			pelicula,
	avg(extract(day from( r.return_date - r.rental_date)))	promedio_dias_alquiler
from rental r 
inner join inventory i on i.inventory_id = r.inventory_id 
inner join film f  on f.film_id = i.film_id 
group by f.film_id,f.title
order by promedio_dias_alquiler desc;



--12.	Rentas por mes y año
select 
	extract(year from r.rental_date) anio,
	extract(month from r.rental_date) mes,
	count(r.rental_id) cantidad_renta
from rental r 
group by extract(year from r.rental_date),
		 extract(month from r.rental_date) 
order by anio,mes;


--13.	Total de ingresos generados
select 
	sum(p.amount) total_ingreso
from payment p ;



--14.	Ingreso total por cada cliente
select 
	c.customer_id,
	concat(c.first_name,' ',c.last_name) nombre,
	Sum(p.amount)		ingreso_total
from payment p 
inner join customer c   on c.customer_id = p.customer_id 
group by c.customer_id,c.first_name,c.last_name
order by ingreso_total  desc;





--15.	Ingreso promedio por tienda
select 
	s.store_id,
	avg(p.amount) Ingreso_promedio
from payment p  
inner join staff s on s.staff_id = p.staff_id 
group by s.store_id 
order by ingreso_promedio desc;




--16.	Total de empleados por tienda
select 
	s.store_id 			tienda,
	count(s.staff_id) 	cantidad_empleados
from staff s 
group by s.store_id;




--17.	Empleado con más pagos procesados
select 
	s.staff_id,
	concat(s.first_name  ,' ',s.last_name ) empleado,
	count(p.payment_id ) Pagos_procesados
from payment p  
inner join staff s on s.staff_id = p.staff_id 
group by s.staff_id,s.first_name,s.last_name 
order by Pagos_procesados desc
limit 1;



--18.	Promedio de monto por transacción procesada por empleado
select 
	s.staff_id,
	concat(s.first_name  ,' ',s.last_name ) empleado,
	avg(p.amount ) Promedio_monto_transaccion
from payment p  
inner join staff s on s.staff_id = p.staff_id 
group by s.staff_id,s.first_name,s.last_name 
order by Promedio_monto_transaccion desc;



--19.	Días con mayor cantidad de rentas
select
    date(r.rental_date) AS fecha,
    count(r.rental_id) AS cantidad_rentas
from rental r
group by date(r.rental_date)
order by cantidad_rentas desc;


-- 20.	Correlación entre duración y costo de renta de las películas
select 
	corr(f.length, f.rental_rate)  correlacion_duracion_costo
from film f;



--21.	Clasifica a los clientes según su gasto total
select 
	concat(c.first_name,' ',c.last_name) nombre,
	Sum(p.amount)		ingreso_total,
	case 
		when Sum(p.amount)<50 then 'Cliente con gasto bajo'
		when Sum(p.amount) between 50 and 120 then 'Cliente con gasto Medio'
		else 'Cliente con gasto alto'
	end categoria_gasto
from payment p 
inner join customer c   on c.customer_id = p.customer_id 
group by c.first_name,c.last_name
order by ingreso_total  desc;





--22.	Combina cantidad de rentas y promedio de duración de alquiler
select 
	f.film_id,
	f.title 			pelicula,
	count(r.rental_id) 	cantidad_renta,
	avg(extract(day from( r.return_date - r.rental_date)))	promedio_dias_alquiler
from rental r 
inner join inventory i on i.inventory_id = r.inventory_id 
inner join film f  on f.film_id = i.film_id 
group by f.film_id,f.title
order by cantidad_renta desc;



--23.	Calcula ingresos mensuales por tienda y los clasifica en ranking
select 
	s.store_id 			tienda_id,
	extract(year from p.payment_date) anio,
	extract(month from p.payment_date) mes,
	sum(p.amount) 		Ingreso_total,
	rank() over (partition by extract(year from p.payment_date), extract(month from p.payment_date) order by sum(p.amount) desc) raking
from payment p  
inner join staff s on s.staff_id = p.staff_id 
group by s.store_id,extract(year from p.payment_date),extract(month from p.payment_date);





-- 24.	Determina qué actores han participado más y en qué tipo de películas
select 
    a.actor_id,
    concat(a.first_name, ' ', a.last_name) as actor,
    c.name as categoria,
    count(fa.film_id) as cantidad_peliculas
from film_actor fa
inner join actor a on a.actor_id = fa.actor_id
inner join film_category fc on fc.film_id = fa.film_id
inner join category c on c.category_id = fc.category_id
group by a.actor_id, a.first_name, a.last_name, c.name
order by cantidad_peliculas desc;






--25.	Detecta clientes que suelen devolver películas tarde
select 
	c.customer_id,
	concat(c.first_name,' ',c.last_name)	nombre_cliente,
	count(r.rental_id) 						cant_devoluciones_tarde
from rental r 
inner join customer c on c.customer_id = r.customer_id
inner join inventory i on i.inventory_id = r.inventory_id
inner join film f on f.film_id = i.film_id
where r.return_date > r.rental_date + concat(f.rental_duration,  ' days')::interval
group by c.customer_id,c.first_name,c.last_name
order by cant_devoluciones_tarde desc;



