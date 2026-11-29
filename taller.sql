USE EmpresaDB;

-- Consulta 1
SELECT AVG(Salario) AS salario_promedio
FROM Empleado;

-- Consulta 2
SELECT MAX(Salario) AS salario_maximo,
       MIN(Salario) AS salario_minimo
FROM Empleado;

-- Consulta 3
SELECT COUNT(*) AS total_empleados
FROM Empleado;

-- Consulta 4
SELECT SUM(Salario) AS suma_salarios
FROM Empleado;

-- Consulta 5
SELECT AVG(Edad) AS edad_promedio
FROM Empleado;

-- Consulta 6
SELECT d.DeptID,
       d.NombreDepto,
       COUNT(e.EmpID) AS cantidad_empleados
FROM Departamento d
LEFT JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto;

-- Consulta 7
SELECT d.DeptID,
       d.NombreDepto,
       AVG(e.Salario) AS salario_promedio
FROM Departamento d
JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto;

-- Consulta 8
SELECT d.DeptID,
       d.NombreDepto,
       COUNT(e.EmpID) AS cantidad_empleados
FROM Departamento d
JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING COUNT(e.EmpID) > 3;

-- Consulta 9
SELECT d.DeptID,
       d.NombreDepto,
       AVG(e.Salario) AS salario_promedio
FROM Departamento d
JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING AVG(e.Salario) > 4000000;

-- Consulta 10
SELECT d.DeptID,
       d.NombreDepto,
       MAX(e.Salario) AS salario_maximo
FROM Departamento d
JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto;

-- Consulta 11
SELECT e.Nombre,
       e.Apellido,
       d.NombreDepto
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID;

-- Consulta 12
SELECT e.EmpID,
       e.Nombre,
       e.Apellido,
       e.Edad,
       e.Salario,
       d.NombreDepto
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE d.NombreDepto = 'Tecnologia';

-- Consulta 13
SELECT d.NombreDepto,
       COUNT(e.EmpID) AS cantidad_empleados
FROM Departamento d
LEFT JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto;

-- Consulta 14
SELECT e.EmpID,
       e.Nombre,
       e.Apellido,
       d.NombreDepto,
       d.Ubicacion
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE d.Ubicacion LIKE '%Edificio principal%';

-- Consulta 15
SELECT d.NombreDepto,
       CONCAT(e.Nombre, ' ', e.Apellido) AS nombre_completo,
       e.Salario
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
ORDER BY d.NombreDepto ASC, e.Salario DESC;

-- Consulta 16
SELECT EmpID,
       Nombre,
       Apellido,
       Salario
FROM Empleado
WHERE Salario > (
    SELECT AVG(Salario)
    FROM Empleado
);

-- Consulta 17
SELECT EmpID,
       Nombre,
       Apellido,
       Salario
FROM Empleado
WHERE Salario = (
    SELECT MAX(Salario)
    FROM Empleado
);

-- Consulta 18
SELECT e.EmpID,
       e.Nombre,
       e.Apellido,
       e.Salario,
       e.DeptID
FROM Empleado e
WHERE e.Salario > (
    SELECT AVG(e2.Salario)
    FROM Empleado e2
    WHERE e2.DeptID = e.DeptID
);

-- Consulta 19
SELECT d.DeptID,
       d.NombreDepto,
       COUNT(e.EmpID) AS total_empleados
FROM Departamento d
INNER JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING COUNT(e.EmpID) = (
    SELECT MAX(conteo)
    FROM (
        SELECT COUNT(*) AS conteo
        FROM Empleado
        GROUP BY DeptID
    ) AS sub_conteos
);