<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Calculadora de Triángulo</title>
</head>
<body>

<%
    // --- 1. Lógica de Sesión ---
    String nombreUsuario = (String) session.getAttribute("nombreUsuario");
    boolean necesitaNombre = (nombreUsuario == null || nombreUsuario.isEmpty());

    // Si SÍ hay atributo de sesión, imprime el saludo
    if (!necesitaNombre) {
%>
    <h2>¡Bienvenido de nuevo, <%= nombreUsuario %>!</h2>
<%
    }

    // --- 2. Lógica de Cookies ---
    Cookie[] cookies = request.getCookies();
    String lastBase = null;
    String lastAltura = null;
    String lastArea = null;
    String lastPerimetro = null;

    // Si SÍ hay cookies...
    if (cookies != null) {
        for (Cookie c : cookies) {
            switch (c.getName()) {
                case "lastBase":
                    lastBase = c.getValue();
                    break;
                case "lastAltura":
                    lastAltura = c.getValue();
                    break;
                case "lastArea":
                    lastArea = c.getValue();
                    break;
                case "lastPerimetro":
                    lastPerimetro = c.getValue();
                    break;
            }
        }
    }

    // Muestra los datos del último triángulo si se encontraron
    if (lastBase != null) {
%>
    <h3>Último cálculo guardado:</h3>
    <p>
        Base: <%= lastBase %><br>
        Altura: <%= lastAltura %><br>
        Área: <%= lastArea %><br>
        Perímetro: <%= lastPerimetro %>
    </p>
    <hr>
<%
    }
%>

<h2>Cálculo de Área y Perímetro de un Triángulo Equilátero</h2>

<form action="ProcesarTriangulo" method="post">
    <%
        // --- 1. (Continuación) ---
        // Si NO hay atributo de sesión, pregunta el nombre
        if (necesitaNombre) {
    %>
    <label for="nombre">Tu nombre:</label><br>
    <input type="text" id="nombre" name="nombre" required><br><br>
    <%
        }
    %>

    <label for="base">Base (b):</label><br>
    <input type="text" id="base" name="base" required><br><br>

    <label for="altura">Altura (h):</label><br>
    <input type="text" id="altura" name="altura" required><br><br>

    <input type="submit" value="Calcular">
</form>

</body>
</html>