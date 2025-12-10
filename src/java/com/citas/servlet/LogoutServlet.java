package com.citas.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Invalidar la sesión
        if (request.getSession(false) != null) {
            request.getSession().invalidate();
        }
        
        // Redirigir al login con mensaje de éxito
        response.sendRedirect(request.getContextPath() + "/auth/login.jsp?logout=1");
    }
}