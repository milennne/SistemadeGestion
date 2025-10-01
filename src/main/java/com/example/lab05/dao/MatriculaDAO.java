package com.example.lab05.dao;

import com.example.lab05.config.DBConnection;
import com.example.lab05.model.Matricula;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class MatriculaDAO {
    public void insertar(Matricula matricula) throws Exception {
        String sql = "INSERT INTO Matricula (idAlumno, idPeriodo, fechaMatricula, estado) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, matricula.getIdAlumno());
            ps.setInt(2, matricula.getIdPeriodo());
            ps.setDate(3, new java.sql.Date(matricula.getFechaMatricula().getTime()));
            ps.setString(4, matricula.getEstado());
            ps.executeUpdate();
        }
    }

    public List<Matricula> listar() throws Exception {
        List<Matricula> lista = new ArrayList<>();
        String sql = "SELECT * FROM Matricula WHERE estado <> 'anulado'";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Matricula m = new Matricula(
                        rs.getInt("idMatricula"),
                        rs.getInt("idAlumno"),
                        rs.getInt("idPeriodo"),
                        rs.getDate("fechaMatricula"),
                        rs.getString("estado")
                );
                lista.add(m);
            }
        }
        return lista;
    }

    public void actualizarEstado(int idMatricula, String nuevoEstado) throws Exception {
        String sql = "UPDATE Matricula SET estado=? WHERE idMatricula=?";
        try (Connection conn = DBConnection.getConnection()) {

            // Actualizo el estado de la matrícula
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, nuevoEstado);
                ps.setInt(2, idMatricula);
                ps.executeUpdate();
            }

            // Ajusto los detalles según el nuevo estado
            if ("retirado".equalsIgnoreCase(nuevoEstado)) {
                String sqlDetalles = "UPDATE DetalleMatricula SET estado='retirado' WHERE idMatricula=?";
                try (PreparedStatement ps = conn.prepareStatement(sqlDetalles)) {
                    ps.setInt(1, idMatricula);
                    ps.executeUpdate();
                }
            } else if ("anulado".equalsIgnoreCase(nuevoEstado)) {
                String sqlDetalles = "DELETE FROM DetalleMatricula WHERE idMatricula=?";
                try (PreparedStatement ps = conn.prepareStatement(sqlDetalles)) {
                    ps.setInt(1, idMatricula);
                    ps.executeUpdate();
                }
            } else if ("activo".equalsIgnoreCase(nuevoEstado)) {
                String sqlDetalles = "UPDATE DetalleMatricula SET estado='matriculado' WHERE idMatricula=?";
                try (PreparedStatement ps = conn.prepareStatement(sqlDetalles)) {
                    ps.setInt(1, idMatricula);
                    ps.executeUpdate();
                }
            }
        }
    }



}