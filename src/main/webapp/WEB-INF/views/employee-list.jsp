<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<html>
<head>
    <title>Employee List</title>
</head>
<body>

<h2>Danh sách nhân viên</h2>

<table border="1">
    <tr>
        <th>ID</th>
        <th>Họ tên</th>
        <th>Phòng ban</th>
        <th>Lương</th>
        <th>Đánh giá</th>
    </tr>

    <c:forEach var="e" items="${employees}">
        <tr>
            <td>${e.id}</td>
            <td>${e.fullName}</td>
            <td>${e.department}</td>
            <td>${e.salary}</td>

            <td>
                <c:choose>
                    <c:when test="${e.salary >= 1500}">
                        Cao
                    </c:when>
                    <c:when test="${e.salary >= 1000}">
                        Trung bình
                    </c:when>
                    <c:otherwise>
                        Thấp
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>
    </c:forEach>

</table>

</body>
</html>