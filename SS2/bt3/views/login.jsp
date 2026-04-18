<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<form action="/login" method="post">
  Username: <input name="username"/><br>
  Password: <input type="password" name="password"/><br>
  <button type="submit">Login</button>
</form>

<c:if test="${not empty error}">
  <p style="color:red">${error}</p>
</c:if>