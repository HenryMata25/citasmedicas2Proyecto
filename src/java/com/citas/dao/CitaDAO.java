package com.citas.dao;

import com.citas.model.Cita;
import com.citas.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CitaDAO {

    // Agendar cita (paciente)
    public void agendar(Cita cita) throws SQLException {
        String sql = "INSERT INTO citas (id_paciente, id_medico, fecha, hora, estado, motivo) VALUES (?, ?, ?, ?, 'pendiente', ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, cita.getIdPaciente());
            ps.setInt(2, cita.getIdMedico());
            ps.setDate(3, cita.getFecha());
            ps.setTime(4, cita.getHora());
            ps.setString(5, cita.getMotivo());
            ps.executeUpdate();
        }
    }

    // Verificar si el horario ya está ocupado
    public boolean horarioOcupado(int idMedico, Date fecha, Time hora) throws SQLException {
        String sql = "SELECT COUNT(*) FROM citas WHERE id_medico = ? AND fecha = ? AND hora = ? AND estado != 'cancelada'";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idMedico);
            ps.setDate(2, fecha);
            ps.setTime(3, hora);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        }
        return false;
    }

    // Listar citas del paciente
    public List<Cita> listarPorPaciente(int idPaciente) throws SQLException {
        List<Cita> citas = new ArrayList<>();
        String sql = """
            SELECT c.*, u.nombre AS nombre_medico, u.especialidad 
            FROM citas c 
            JOIN usuarios u ON c.id_medico = u.id_usuario 
            WHERE c.id_paciente = ? 
            ORDER BY c.fecha DESC, c.hora DESC
            """;
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idPaciente);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Cita c = new Cita();
                c.setIdCita(rs.getInt("id_cita"));
                c.setFecha(rs.getDate("fecha"));
                c.setHora(rs.getTime("hora"));
                c.setEstado(rs.getString("estado"));
                c.setNombreMedico(rs.getString("nombre_medico"));
                c.setEspecialidad(rs.getString("especialidad"));
                citas.add(c);
            }
        }
        return citas;
    }

    // Listar citas del médico (para aceptar/rechazar)
    public List<Cita> listarPorMedico(int idMedico) throws SQLException {
        List<Cita> citas = new ArrayList<>();
        String sql = """
            SELECT c.*, u.nombre AS nombre_paciente 
            FROM citas c 
            JOIN usuarios u ON c.id_paciente = u.id_usuario 
            WHERE c.id_medico = ? 
            ORDER BY c.fecha, c.hora
            """;
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idMedico);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Cita c = new Cita();
                c.setIdCita(rs.getInt("id_cita"));
                c.setIdPaciente(rs.getInt("id_paciente"));
                c.setFecha(rs.getDate("fecha"));
                c.setHora(rs.getTime("hora"));
                c.setEstado(rs.getString("estado"));
                c.setNombrePaciente(rs.getString("nombre_paciente"));
                citas.add(c);
            }
        }
        return citas;
    }
}