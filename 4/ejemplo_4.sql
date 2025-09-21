-- Crear una tabla de empleados
CREATE TABLE empleados (
    id_empleado INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    salario DECIMAL(10, 2),
    fecha_ingreso DATE
);

-- Agregar una columna a una tabla existente
ALTER TABLE empleados
ADD COLUMN departamento VARCHAR(50);

-- Eliminar una tabla 
DROP TABLE IF EXISTS empleados;