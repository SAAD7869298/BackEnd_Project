<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>homepage</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/bootstrap.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

</head>
<body>

<p>
    hello ${pageContext.request.userPrincipal.name}
</p>

<p>
    has roles : ${pageContext.request.userPrincipal}
</p>

<form:form method="post" action="${pageContext.request.contextPath}/logoutApp">
    <input type="submit" value="logout" class="btn btn-danger"/>
</form:form>

<c:if test="${pageContext.request.isUserInRole('ROLE_ADMIN')}">
    <form:form method="get" action="${pageContext.request.contextPath}/adminPage">
        <input type="submit" value="admin" class="btn btn-info"/>
    </form:form>
</c:if>

<c:if test="${pageContext.request.isUserInRole('ROLE_USER')}">
    <form:form method="get" action="${pageContext.request.contextPath}/userPage">
        <input type="submit" value="user" class="btn btn-light"/>
    </form:form>
</c:if>

<c:if test="${pageContext.request.isUserInRole('ROLE_SYSTEM')}">
    <form:form method="get" action="${pageContext.request.contextPath}/systemPage">
        <input type="submit" value="system" class="btn btn-link"/>
    </form:form>
</c:if>

</body>
</html>
