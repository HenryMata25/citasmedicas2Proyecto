package com.citas.servlet;

import com.citas.dao.UsuarioDAO;
import com.citas.model.Usuario;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/CrearMedicoServlet")
public class CrearMedicoServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Usuario admin = (Usuario) request.getSession().getAttribute("usuario");
        if (admin == null || !"admin".equals(admin.getRol())) {
            response.sendRedirect("auth/login.jsp");
            return;
        }

        String password = request.getParameter("password");
        if (password.length() < 8) {
            response.sendRedirect("admin/crear_medico.jsp?error=pass");
            return;
        }

        Usuario medico = new Usuario();
        medico.setNombre(request.getParameter("nombre"));
        medico.setUsername(request.getParameter("username"));
        medico.setCorreo(request.getParameter("correo"));
        medico.setContraseña(password);
        medico.setRol("medico");
        medico.setEspecialidad(request.getParameter("especialidad"));

        try {
            new UsuarioDAO().registrar(medico);
            response.sendRedirect("admin/crear_medico.jsp?exito=1");
        } catch (Exception e) {
            response.sendRedirect("admin/crear_medico.jsp?error=duplicate");
        }
    }
}