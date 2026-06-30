WITH RECURSIVE
    Subordinates AS (
        SELECT EmployeeID
        FROM Employees
        WHERE
            EmployeeID = 1
        UNION ALL
        SELECT Employees.EmployeeID
        FROM
            Employees
            INNER JOIN Subordinates ON Employees.ManagerID = Subordinates.EmployeeID
    )

-- как task1, плюс число задач и прямых подчинённых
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
    (
        SELECT COUNT(*)
        FROM Tasks
        WHERE
            Tasks.AssignedTo = Employees.EmployeeID
    ) AS TotalTasks,
    (
        SELECT COUNT(*)
        FROM Employees AS Subordinate
        WHERE
            Subordinate.ManagerID = Employees.EmployeeID
    ) AS TotalSubordinates
FROM
    Subordinates
    JOIN Employees ON Subordinates.EmployeeID = Employees.EmployeeID
    JOIN Departments ON Employees.DepartmentID = Departments.DepartmentID
    JOIN Roles ON Employees.RoleID = Roles.RoleID
ORDER BY Employees.Name;
