// src/com/citas/dao/UsuarioDAO.java
package com.citas.dao;

import com.citas.model.Usuario;
import com.citas.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UsuarioDAO {

    public void registrar(Usuario usuario) throws SQLException {
        String sql = "INSERT INTO usuarios (nombre, username, correo, contraseña, rol, especialidad, telefono) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, usuario.getNombre());
            ps.setString(2, usuario.getUsername());
            ps.setString(3, usuario.getCorreo());
            ps.setString(4, usuario.getContraseña());
            ps.setString(5, usuario.getRol());
            ps.setString(6, usuario.getEspecialidad());
            ps.setString(7, usuario.getTelefono());
            ps.executeUpdate();
        }
    }

    public Usuario login(String correo, String contraseña) throws SQLException {
        String sql = "SELECT * FROM usuarios WHERE correo = ? AND contraseña = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, correo);
            ps.setString(2, contraseña);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Usuario u = new Usuario();
                u.setId(rs.getInt("id_usuario"));
                u.setNombre(rs.getString("nombre"));
                u.setUsername(rs.getString("username"));
                u.setCorreo(rs.getString("correo"));
                u.setRol(rs.getString("rol"));
                u.setEspecialidad(rs.getString("especialidad"));
                u.setTelefono(rs.getString("telefono"));
                return u;
            }
        }
        return null;
    }

    public List<Usuario> listarMedicosPorEspecialidad(String especialidad) throws SQLException {
        List<Usuario> medicos = new ArrayList<>();
        String sql = "SELECT id_usuario, nombre, especialidad FROM usuarios WHERE rol = 'medico' AND especialidad = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, especialidad);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Usuario m = new Usuario();
                m.setId(rs.getInt("id_usuario"));
                m.setNombre(rs.getString("nombre"));
                m.setEspecialidad(rs.getString("especialidad"));
                medicos.add(m);
            }
        }
        return medicos;
    }
}