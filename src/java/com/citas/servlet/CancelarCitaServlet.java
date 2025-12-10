package com.citas.servlet;

import com.citas.dao.CitaDAO;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.citas.util.DBConnection;

@WebServlet("/CancelarCitaServlet")
public class CancelarCitaServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int idCita = Integer.parseInt(request.getParameter("id"));
        try (Connection con = DBConnection.getConnection()) {
            String sql = "UPDATE citas SET estado = 'cancelada' WHERE id_cita = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, idCita);
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        response.sendRedirect("paciente/mis_citas.jsp");
    }
}