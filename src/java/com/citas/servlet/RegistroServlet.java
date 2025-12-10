package com.citas.servlet;

import com.citas.dao.UsuarioDAO;
import com.citas.model.Usuario;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/RegistroServlet")
public class RegistroServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String nombre = request.getParameter("nombre").trim();
        String username = request.getParameter("username").trim();
        String correo = request.getParameter("correo").trim();
        String password = request.getParameter("password");
        String telefono = request.getParameter("telefono");

        // Validaciones
        if (password.length() < 8) {
            response.sendRedirect("auth/registro.jsp?error=pass");
            return;
        }
        if (username.length() < 4) {
            response.sendRedirect("auth/registro.jsp?error=duplicate");
            return;
        }

        Usuario usuario = new Usuario();
        usuario.setNombre(nombre);
        usuario.setUsername(username);
        usuario.setCorreo(correo);
        usuario.setContraseña(password); 
        usuario.setRol("paciente");
        usuario.setTelefono(telefono);

        UsuarioDAO dao = new UsuarioDAO();
        try {
            dao.registrar(usuario);
            response.sendRedirect("auth/registro.jsp?exito=1");
        } catch (Exception e) {
            // Si hay error de duplicado (correo o username)
            if (e.getMessage().contains("Duplicate entry")) {
                response.sendRedirect("auth/registro.jsp?error=duplicate");
            } else {
                response.sendRedirect("auth/registro.jsp?error=1");
            }
        }
    }
}