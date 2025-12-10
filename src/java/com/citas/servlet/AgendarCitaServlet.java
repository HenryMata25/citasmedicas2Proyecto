package com.citas.servlet;

import com.citas.dao.CitaDAO;
import com.citas.model.Cita;
import com.citas.model.Usuario;
import java.io.IOException;
import java.sql.Date;
import java.sql.Time;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AgendarCitaServlet")
public class AgendarCitaServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Usuario usuario = (Usuario) request.getSession().getAttribute("usuario");
        if(usuario == null || !"paciente".equals(usuario.getRol())) {
            response.sendRedirect("auth/login.jsp");
            return;
        }

        try {
            Cita cita = new Cita();
            cita.setIdPaciente(usuario.getId());
            cita.setIdMedico(Integer.parseInt(request.getParameter("idMedico")));
            cita.setFecha(Date.valueOf(request.getParameter("fecha")));
            cita.setHora(Time.valueOf(request.getParameter("hora")));
            cita.setMotivo(request.getParameter("motivo"));

            CitaDAO dao = new CitaDAO();
            
            // Verificar disponibilidad REAL
            if (dao.horarioOcupado(cita.getIdMedico(), cita.getFecha(), cita.getHora())) {
                response.sendRedirect("paciente/agendar.jsp?error=1");
                return;
            }

            dao.agendar(cita);
            response.sendRedirect("paciente/agendar.jsp?exito=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("paciente/agendar.jsp?error=1");
        }
    }
}