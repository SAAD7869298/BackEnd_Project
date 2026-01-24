<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/bootstrap.min.css">
</head>

<body>
<div class="container" style="margin-top:50px;">
    <div class="row">
        <div class="col-md-4 col-md-offset-4">

            <h3>Register New User</h3>

            <c:if test="${error != null}">
                <div class="alert alert-danger">${error}</div>
            </c:if>

            <form action="${pageContext.request.contextPath}/saveUser" method="post">

                <input type="hidden"
                       name="${_csrf.parameterName}"
                       value="${_csrf.token}" />

                <div class="form-group">
                    <input type="text" name="username"
                           class="form-control"
                           placeholder="Username" required/>
                </div>

                <div class="form-group">
                    <input type="password" name="password"
                           class="form-control"
                           placeholder="Password" required/>
                </div>

                <div class="form-group">
                    <input type="password" name="confirmPassword"
                           class="form-control"
                           placeholder="Confirm Password" required/>
                </div>

                <button type="submit" class="btn btn-primary btn-block">
                    Register
                </button>
            </form>

            <hr>
            <a href="${pageContext.request.contextPath}/showlogin">
                Back to Login
            </a>

        </div>
    </div>
</div>
</body>
</html>
