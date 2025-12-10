package com.citas.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.citas.util.DBConnection;
import java.sql.*;

@WebServlet("/ConfirmarCitaServlet")
public class ConfirmarCitaServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int idCita = Integer.parseInt(request.getParameter("id"));
        String accion = request.getParameter("accion"); // "aceptar" o "rechazar"
        
        String estado = "aceptar".equals(accion) ? "confirmada" : "cancelada";
        
        try (Connection con = DBConnection.getConnection()) {
            String sql = "UPDATE citas SET estado = ? WHERE id_cita = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, estado);
            ps.setInt(2, idCita);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        response.sendRedirect("medico/pendientes.jsp");
    }
}