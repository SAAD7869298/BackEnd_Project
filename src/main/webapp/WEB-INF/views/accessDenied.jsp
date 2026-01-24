<%@taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <title>Access Denied</title>

    <!-- Reference Bootstrap files -->
    <%--    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css">--%>

    <%--    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.2.0/jquery.min.js"></script>--%>

    <%--    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>--%>
    <%--    <link rel="stylesheet" href="https://www.w3schools.com/w3css/4/w3.css">--%>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/bootstrap.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

</head>
<body>
<div class="backgroundimage">
    <div class="text-wrapper">
        <div class="title" data-content="404">
            403 - ACCESS DENIED
        </div>

        <div class="subtitle">
            Oops, You don't have permission to access this page.
        </div>
        <div class="isi">
            A web server may return a 403 Forbidden HTTP status code in response to a request from a client for a web
            page
            or resource to indicate that the server can be reached and understood the request, but refuses to take any
            further action. Status code 403 responses are the result of the web server being configured to deny access,
            for
            some reason, to the requested resource by the client.
        </div>

         <div class="buttons">
                <a class="button" href="${pageContext.request.contextPath}/home">Go to homepage</a>
        </div>
    </div>
</div>
</body>

</html>
