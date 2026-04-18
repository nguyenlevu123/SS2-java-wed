<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
  <title>${reportTitle}</title>
</head>

<body>

<h1>${reportTitle}</h1>

<!-- Hiển thị danh sách sinh viên -->
<c:if test="${not empty studentList}">
  <table border="1">
    <tr>
      <th>STT</th>
      <th>Họ tên</th>
      <th>Điểm</th>
      <th>Xếp loại</th>
    </tr>

    <c:forEach var="sv" items="${studentList}" varStatus="loop">
      <tr>
        <td>${loop.index + 1}</td>

        <!-- chống XSS -->
        <td><c:out value="${sv.fullName}" /></td>

        <td>${sv.score}</td>

        <!-- Xếp loại: nên đặt ở model/service, nhưng nếu bắt buộc JSP thì dùng c:choose -->
        <td>
          <c:choose>
            <c:when test="${sv.score >= 90}">Xuất sắc</c:when>
            <c:when test="${sv.score >= 80}">Giỏi</c:when>
            <c:when test="${sv.score >= 70}">Khá</c:when>
            <c:when test="${sv.score >= 60}">Trung bình khá</c:when>
            <c:when test="${sv.score >= 50}">Trung bình</c:when>
            <c:otherwise>Yếu</c:otherwise>
          </c:choose>
        </td>
      </tr>
    </c:forEach>
  </table>
</c:if>

<!-- Không có dữ liệu -->
<c:if test="${empty studentList}">
  <p>Không có dữ liệu sinh viên</p>
</c:if>

</body>
</html>