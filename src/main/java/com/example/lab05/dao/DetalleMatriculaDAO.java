package com.example.lab05.dao;

import com.example.lab05.config.DBConnection;
import com.example.lab05.model.DetalleMatricula;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class DetalleMatriculaDAO {

    public void insertar(DetalleMatricula detalle) throws Exception {
        String sql = "INSERT INTO DetalleMatricula (idMatricula, idCurso, estado) VALUES (?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, detalle.getIdMatricula());
            ps.setInt(2, detalle.getIdCurso());
            ps.setString(3, detalle.getEstado());
            ps.executeUpdate();
        }
    }

    public List<DetalleMatricula> listar() throws Exception {
        List<DetalleMatricula> lista = new ArrayList<>();
        String sql = "SELECT * FROM DetalleMatricula";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                DetalleMatricula d = new DetalleMatricula(
                        rs.getInt("idDetalle"),
                        rs.getInt("idMatricula"),
                        rs.getInt("idCurso"),
                        rs.getString("estado")
                );
                lista.add(d);
            }
        }
        return lista;
    }
    public DetalleMatricula obtenerPorAlumnoYCurso(int idAlumno, int idCurso) throws Exception {
        String sql = "SELECT dm.idDetalle, dm.idMatricula, dm.idCurso, dm.estado " +
                "FROM DetalleMatricula dm " +
                "JOIN Matricula m ON dm.idMatricula = m.idMatricula " +
                "WHERE m.idAlumno = ? AND dm.idCurso = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, idAlumno);
            ps.setInt(2, idCurso);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new DetalleMatricula(
                            rs.getInt("idDetalle"),
                            rs.getInt("idMatricula"),
                            rs.getInt("idCurso"),
                            rs.getString("estado")
                    );
                }
            }
        }
        return null;
    }

}