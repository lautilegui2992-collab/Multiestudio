SELECT * FROM hospital.paciente;

-- 1. Generar el código para crear la Tabla PACIENTE.
-- ALUMNOS.
-- Usar genero char(1) not null;

-- 2. Generar el código que inserte los datos incluidos en la tabla PACIENTE.

-- ALUMNOS. 
-- Opción 1
-- Paciente 15223
insert into paciente (campos)
		values (valores);
-- Paciente 15224        
insert into paciente (campos)
		values (valores);
-- ...
-- Paciente 15229
insert into paciente (campos)
		values (valores);
        

-- Opción 2 (una sola sentencia INSERT)
-- Pacientes 15223 al 15229
insert into paciente (campos)
		values (valores), -- 15223
			   (valores), -- 15224
               -- ...
               (valores) -- 15229      
               ;

-- 3. Insertar adicionalmente dos pacientes dentro de la tabla.

insert into paciente (id_paciente, apellido, nombre, fec_nac, genero, peso, altura, esta_vacunado)
              values (15230, 'Gómez', 'Laura', '2000-01-15', 'F', 65.5, 1.67, 'Y'),  
                     (15231, 'Sosa', 'Pedro', '1995-02-22', 'M', 71, 1.72, 'N');

-- 4. Actualizar el estado de Vacunado en YES para aquellos pacientes que son
-- de Genero F y el DOB está entre el 2015 y 2019.

select * 
from paciente
where genero = 'F' 
  and fec_nac between '2015-01-01' and '2019-12-31';

-- Opción A
update paciente
set esta_vacunado = 'Y'
where genero = 'F' 
  and fec_nac between '2015-01-01' and '2019-12-31';
  
-- Opción B
update paciente
set esta_vacunado = 'Y'
where genero = 'F' 
  and year(fec_nac) >= 2015 and year(fec_nac) <= 2019;

-- Opción C
update paciente
set esta_vacunado = 'Y'
where genero = 'F' 
  and year(fec_nac) between 2015 and 2019;

-- Ejemplo de que la condición sea desde Ene de 2015 hasta Feb de 2019.
update paciente
set esta_vacunado = 'Y'
where genero = 'F' 
  and fec_nac >= '2015-01-01' 
  and fec_nac < '2019-03-01';

-- Ejemplo de que la condición sea desde Ene de 2015 hasta Feb de 2015.
update paciente
set esta_vacunado = 'Y'
where genero = 'F' 
  and year(fec_nac) = 2015
  and month(fec_nac) between 1 and 2;

-- 5. Actualizar la columna Genero (SEX) de F a Femenino de las pacientes 15223, 15225 y 15229.

alter table paciente 
modify column genero varchar(25) not null;

select * 
from paciente
where id_paciente in (15223,15225,15229);

update paciente
set genero = 'Femenino'
where id_paciente in (15223,15225,15229);

-- 6. Incrementar en 2kg aquellos pacientes que su altura este por arriba de los 39.

update paciente
set peso = peso + 2 
where altura > 39;

-- 7. Eliminar de la tabla aquellos pacientes donde en el campo Nombre contengan la secuencia de letras “am”.

select *
from paciente
where lower(nombre) like '%am%';

delete from paciente
where lower(nombre) like '%am%';

-- 8. Eliminar de la tabla aquellos pacientes donde el Genero sea M, no esté vacunado y el DOB este entre el 2014 y 2015.

select *
from paciente
where 'a' = 'a'
  and genero = 'M' 
  and esta_vacunado = 'N'
  and year(fec_nac) between 2014 and 2015;

delete from paciente
where genero = 'M' 
  and esta_vacunado = 'N'
  and year(fec_nac) between 2014 and 2015;

-- 9. Borrar el contenido de toda la tabla de manera más ágil y con el menor costo.

truncate paciente_x;

select *
from paciente_x;

insert into paciente_x (id_paciente, apellido, nombre, fec_nac, genero, peso, altura, esta_vacunado)
				select id_paciente, apellido, nombre, fec_nac, genero, peso, altura, esta_vacunado
				from paciente;

-- 10. Eliminar la Tabla. 
drop table paciente_x;
