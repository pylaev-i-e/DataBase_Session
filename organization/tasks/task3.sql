WITH RECURSIVE
    SubordinateTree AS (
        -- для каждого сотрудника строим дерево его подчинённых
        SELECT
            Employees.EmployeeID AS RootID,
            Employees.EmployeeID AS EmployeeInTree
        FROM Employees
        UNION ALL
        SELECT
            SubordinateTree.RootID,
            Employees.EmployeeID
        FROM
            SubordinateTree
            JOIN Employees ON Employees.ManagerID = SubordinateTree.EmployeeInTree
    ),
    SubordinateCounts AS (
        SELECT
            SubordinateTree.RootID AS EmployeeID,
            COUNT(*) - 1 AS TotalSubordinates
        FROM SubordinateTree
        GROUP BY
            SubordinateTree.RootID
    )

-- выводим менеджеров с хотя бы одним подчинённым
SELECT
    Employees.EmployeeID,
    Employees.Name AS EmployeeName,
    Employees.ManagerID,
    Departments.DepartmentName,
    Roles.RoleName,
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
    ) AS TaskNames,
    SubordinateCounts.TotalSubordinates
FROM
    Employees
    JOIN Departments ON Employees.DepartmentID = Departments.DepartmentID
    JOIN Roles ON Employees.RoleID = Roles.RoleID
    JOIN SubordinateCounts ON Employees.EmployeeID = SubordinateCounts.EmployeeID
WHERE
    Roles.RoleName = 'Менеджер'
    AND SubordinateCounts.TotalSubordinates > 0
ORDER BY Employees.Name;
