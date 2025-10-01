package com.example.lab05.dao;


import com.example.lab05.config.DBConnection;
import com.example.lab05.model.PeriodoAcademico;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class PeriodoAcademicoDAO {

    public void insertar(PeriodoAcademico periodo) throws Exception {
        String sql = "INSERT INTO PeriodoAcademico (nombrePeriodo, fechaInicio, fechaFin, estado) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, periodo.getNombrePeriodo());
            ps.setDate(2, new java.sql.Date(periodo.getFechaInicio().getTime()));
            ps.setDate(3, new java.sql.Date(periodo.getFechaFin().getTime()));
            ps.setString(4, periodo.getEstado());
            ps.executeUpdate();
        }
    }



    public List<PeriodoAcademico> listar() throws Exception {
        List<PeriodoAcademico> lista = new ArrayList<>();
        String sql = "SELECT * FROM PeriodoAcademico";
        LocalDate hoy = LocalDate.now();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                PeriodoAcademico p = new PeriodoAcademico(
                        rs.getInt("idPeriodo"),
                        rs.getString("nombrePeriodo"),
                        rs.getDate("fechaInicio"),
                        rs.getDate("fechaFin"),
                        rs.getString("estado")
                );
                LocalDate fechaFin = ((java.sql.Date) p.getFechaFin()).toLocalDate();
                if (fechaFin.isBefore(hoy) && p.getEstado().equalsIgnoreCase("activo")) {
                    // Marcar como inactivo en la BD
                    String update = "UPDATE PeriodoAcademico SET estado=? WHERE idPeriodo=?";
                    try (PreparedStatement psUpdate = conn.prepareStatement(update)) {
                        psUpdate.setString(1, "inactivo");
                        psUpdate.setInt(2, p.getIdPeriodo());
                        psUpdate.executeUpdate();
                    }
                    p.setEstado("inactivo");
                }

                lista.add(p);
            }
        }
        return lista;
    }

    public List<PeriodoAcademico> listarActivos() throws Exception {
        List<PeriodoAcademico> lista = new ArrayList<>();
        String sql = "SELECT * FROM PeriodoAcademico WHERE estado='activo'";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                PeriodoAcademico p = new PeriodoAcademico(
                        rs.getInt("idPeriodo"),
                        rs.getString("nombrePeriodo"),
                        rs.getDate("fechaInicio"),
                        rs.getDate("fechaFin"),
                        rs.getString("estado")
                );
                lista.add(p);
            }
        }
        return lista;
    }


}