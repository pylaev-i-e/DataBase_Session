WITH RECURSIVE
    Subordinates AS (
        -- добавляем сотрудника с id 1
        SELECT EmployeeID
        FROM Employees
        WHERE
            EmployeeID = 1
        UNION ALL
        -- добавляем прямых подчинённых
        SELECT Employees.EmployeeID
        FROM
            Employees
            INNER JOIN Subordinates ON Employees.ManagerID = Subordinates.EmployeeID
    )

-- селектим сотрудников и их данные в соответствии с требованиями
SELECT
    Employees.EmployeeID,
    Employees.Name AS EmployeeName,
    Employees.ManagerID,
    Departments.DepartmentName,
    Roles.RoleName,
    -- конкатенируем проекты и задачи
    (
        SELECT GROUP_CONCAT(DISTINCT Projects.ProjectName ORDER BY Projects.ProjectName SEPARATOR ',')
        FROM Projects
        WHERE
            Projects.DepartmentID = Employees.DepartmentID
    ) AS ProjectNames,
    (
        SELECT GROUP_CONCAT(Tasks.TaskName ORDER BY Tasks.TaskName SEPARATOR ', ')
        FROM Tasks
        WHERE
            Tasks.AssignedTo = Employees.EmployeeID
    ) AS TaskNames
FROM
    Subordinates
    JOIN Employees ON Subordinates.EmployeeID = Employees.EmployeeID
    JOIN Departments ON Employees.DepartmentID = Departments.DepartmentID
    JOIN Roles ON Employees.RoleID = Roles.RoleID
ORDER BY Employees.Name;
