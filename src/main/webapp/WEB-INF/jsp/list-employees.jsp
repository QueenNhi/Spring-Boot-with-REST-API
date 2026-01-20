<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<html>
<head>
    <title>Danh sách nhân viên</title>
    <style>
        table { border-collapse: collapse; width: 60%; margin: 20px auto; }
        th, td { border: 1px solid black; padding: 10px; text-align: center; }
        th { background-color: #f0f0f0; }

        /* YÊU CẦU 4: Class tô đỏ chữ */
        .highlight { color: red; font-weight: bold; }
    </style>
</head>
<body>

<h2 style="text-align: center">Danh sách nhân viên (JSTL)</h2>

<table>
    <thead>
    <tr>
        <th>ID</th>
        <th>Họ Tên</th>
        <th>Lương ($)</th>
        <th>Xếp Loại (Yêu cầu 5)</th>
    </tr>
    </thead>
    <tbody>

    <c:forEach var="nv" items="${nhanVienList}">

        <tr class="${nv.salary > 1000 ? 'highlight' : ''}">
            <td>${nv.id}</td>
            <td>${nv.name}</td>
            <td>${nv.salary}</td>

            <td>
                <c:choose>
                    <c:when test="${nv.salary > 1000}">
                        <span style="color: green">Giỏi</span>
                    </c:when>
                    <c:otherwise>
                        <span style="color: grey">Khá</span>
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>
    </c:forEach>

    </tbody>
</table>

</body>
</html>