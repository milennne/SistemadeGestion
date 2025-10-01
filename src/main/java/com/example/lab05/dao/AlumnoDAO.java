package com.example.lab05.dao;

import com.example.lab05.config.DBConnection;
import com.example.lab05.model.Alumno;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class AlumnoDAO {
    public void insertar(Alumno alumno) throws Exception {
        String sql = "INSERT INTO Alumno (nombres, apellidos, dni, email) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, alumno.getNombres());
            ps.setString(2, alumno.getApellidos());
            ps.setString(3, alumno.getDni());
            ps.setString(4, alumno.getEmail());
            ps.executeUpdate();
        }
    }

    public List<Alumno> listar() throws Exception {
        List<Alumno> lista = new ArrayList<>();
        String sql = "SELECT DISTINCT a.* " +
                "FROM Alumno a " +
                "LEFT JOIN Matricula m ON a.idAlumno = m.idAlumno " +
                "WHERE m.idMatricula IS NULL OR m.estado <> 'anulado'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Alumno a = new Alumno(
                        rs.getInt("idAlumno"),
                        rs.getString("nombres"),
                        rs.getString("apellidos"),
                        rs.getString("dni"),
                        rs.getString("email")
                );
                lista.add(a);
            }
        }
        return lista;
    }


}