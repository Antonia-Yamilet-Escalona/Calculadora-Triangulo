package com.miempresa.calculadoratriangulo;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

// 5. Se crea el servlet y se mapea a la URL "/ProcesarTriangulo"
@WebServlet(name = "ProcesarTrianguloServlet", urlPatterns = {"/ProcesarTriangulo"})
public class ProcesarTrianguloServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        try {
            // --- 5. Lógica de Sesión ---
            HttpSession session = request.getSession();
            String nombre = request.getParameter("nombre");

            // Si se envió un nombre en el form, guardarlo en la sesión
            if (nombre != null && !nombre.trim().isEmpty()) {
                session.setAttribute("nombreUsuario", nombre);
            }

            // --- 5. Lógica de Cálculo ---
            double base = Double.parseDouble(request.getParameter("base"));
            double altura = Double.parseDouble(request.getParameter("altura"));

            // Se manda llamar a la clase Triangulo
            Triangulo triangulo = new Triangulo(base, altura);
            double area = triangulo.getArea();
            double perimetro = triangulo.getPerimetro(); // Usando la clase corregida

            // --- 5. Lógica de Cookies ---
            // Guardar los resultados en cookies
            Cookie cBase = new Cookie("lastBase", String.valueOf(base));
            Cookie cAltura = new Cookie("lastAltura", String.valueOf(altura));
            Cookie cArea = new Cookie("lastArea", String.valueOf(area));
            Cookie cPerimetro = new Cookie("lastPerimetro", String.valueOf(perimetro));

            // Definir un tiempo de vida (ej. 1 día)
            int unDia = 60 * 60 * 24;
            cBase.setMaxAge(unDia);
            cAltura.setMaxAge(unDia);
            cArea.setMaxAge(unDia);
            cPerimetro.setMaxAge(unDia);

            // Añadir las cookies a la respuesta
            response.addCookie(cBase);
            response.addCookie(cAltura);
            response.addCookie(cArea);
            response.addCookie(cPerimetro);

            // --- 6. Enviar datos a la JSP (Vista) ---
            // Se guardan los resultados en atributos de la petición
            request.setAttribute("base", base);
            request.setAttribute("altura", altura);
            request.setAttribute("area", area);
            request.setAttribute("perimetro", perimetro);

            // Redirigir a la JSP de resultados
            RequestDispatcher dispatcher = request.getRequestDispatcher("resultado.jsp");
            dispatcher.forward(request, response);

        } catch (NumberFormatException e) {
            // Manejo básico de error si no ingresan números
            request.setAttribute("error", "Por favor, ingresa solo números válidos para base y altura.");
            RequestDispatcher dispatcher = request.getRequestDispatcher("resultado.jsp");
            dispatcher.forward(request, response);
        }
    }
}