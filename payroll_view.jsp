<%-- 
    Document   : payroll_view.jsp
    Created on : 12 May 2026, 4:22:58 pm
    Author     : asmawi
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Employee Payroll System</title>
    <style>
        table { border-collapse: collapse; width: 60%; margin: 20px 0; }
        th, td { border: 1px solid #dddddd; text-align: left; padding: 12px; }
        th { background-color: #f2f2f2; }
        .senior { color: green; font-weight: bold; }
        .junior { color: blue; }
    </style>
</head>
<body>
    <h2>Employee Payroll Display System</h2>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Salary (RM)</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="emp" items="${employeeList}">
                <tr>
                    <td>${emp.id}</td>
                    <td>${emp.name}</td>
                    <td>${emp.salary}</td>
                    <td>
                        <c:choose>
                            <c:when test="${emp.salary >= 3000}">
                                <span class="senior">Senior</span>
                            </c:when>
                            <c:otherwise>
                                <span class="junior">Junior</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>