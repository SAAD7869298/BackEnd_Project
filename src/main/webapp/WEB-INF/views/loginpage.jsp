<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <meta charset="UTF-8">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/bootstrap.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<div class="container" style="margin-top:50px;">
    <div class="row">
        <div class="col-md-4 col-md-offset-4">

            <form action="${pageContext.request.contextPath}/loginApp" method="post">

                <input type="hidden"
                       name="${_csrf.parameterName}"
                       value="${_csrf.token}" />

                <h3>Login</h3>

                <c:if test="${param.error != null}" >
                    <i>username or password not correct</i>
                </c:if>

                <c:if test="${param.logout != null}" >
                    <i>logout ok</i>
                </c:if>

                <div class="form-group">
                    <input type="text" name="username"
                           class="form-control"
                           placeholder="Username"/>
                </div>

                <div class="form-group">
                    <input type="password" name="password"
                           class="form-control"
                           placeholder="Password"/>
                </div>

                <button type="submit"
                        class="btn btn-success btn-block">
                    Login
                </button>

                <hr>
                <a href="${pageContext.request.contextPath}/register">
                    Create New Account
                </a>

            </form>

        </div>
    </div>
</div>

</body>
</html>
