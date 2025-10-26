<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Resultado del Cálculo</title>
</head>
<body>

<h1>Resultado del Cálculo</h1>

<%
    // 6. La JSP solo debe mostrar el resultado que le envíe el servlet
    String error = (String) request.getAttribute("error");

    if (error != null) {
%>
    <p style="color:red;"><%= error %></p>
<%
    } else {
        // Obtener los atributos enviados por el Servlet
        Double base = (Double) request.getAttribute("base");
        Double altura = (Double) request.getAttribute("altura");
        Double area = (Double) request.getAttribute("area");
        Double perimetro = (Double) request.getAttribute("perimetro");
%>
    <p>Base: <%= base %></p>
    <p>Altura: <%= altura %></p>
    <p><strong>El área del triángulo es: <%= area %></strong></p>
    <p><strong>El perímetro del triángulo es: <%= perimetro %></strong></p>
<%
    }
%>

<br>
<a href="index.jsp">Volver</a>

</body>
</html>