package com.citas.servlet;

import com.citas.dao.UsuarioDAO;
import com.citas.model.Usuario;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ListarMedicosServlet")
public class ListarMedicosServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        String especialidad = request.getParameter("especialidad");
        if (especialidad == null || especialidad.isEmpty()) {
            out.print("<option value=''>-- Seleccione médico --</option>");
            return;
        }
        
        try {
            UsuarioDAO dao = new UsuarioDAO();
            List<Usuario> medicos = dao.listarMedicosPorEspecialidad(especialidad);
            
            if (medicos.isEmpty()) {
                out.print("<option disabled>No hay médicos disponibles</option>");
            } else {
                out.print("<option value=''>-- Seleccione médico --</option>");
                for (Usuario m : medicos) {
                    out.print("<option value='" + m.getId() + "'>" + 
                              m.getNombre() + " - " + m.getEspecialidad() + "</option>");
                }
            }
        } catch (Exception e) {
            out.print("<option value=''>Error al cargar</option>");
        }
    }
}