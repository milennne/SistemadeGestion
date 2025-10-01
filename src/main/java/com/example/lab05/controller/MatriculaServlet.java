package com.example.lab05.controller;


import com.example.lab05.dao.AlumnoDAO;
import com.example.lab05.dao.MatriculaDAO;
import com.example.lab05.dao.PeriodoAcademicoDAO;
import com.example.lab05.model.Alumno;
import com.example.lab05.model.Matricula;
import com.example.lab05.model.PeriodoAcademico;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@WebServlet("/matriculas")
public class MatriculaServlet extends HttpServlet {

    private MatriculaDAO matriculaDAO = new MatriculaDAO();
    private AlumnoDAO alumnoDAO = new AlumnoDAO();
    private PeriodoAcademicoDAO periodoDAO = new PeriodoAcademicoDAO();
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Matricula> matriculas = matriculaDAO.listar();
            List<Alumno> alumnos = alumnoDAO.listar();
            List<PeriodoAcademico> periodos = periodoDAO.listarActivos();

            request.setAttribute("listaMatriculas", matriculas);
            request.setAttribute("listaAlumnos", alumnos);
            request.setAttribute("listaPeriodos", periodos);

            request.getRequestDispatcher("/matriculas.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String action = request.getParameter("action");

            if ("updateEstado".equals(action)) {
                int idMatricula = Integer.parseInt(request.getParameter("idMatricula"));
                String nuevoEstado = request.getParameter("nuevoEstado");
                matriculaDAO.actualizarEstado(idMatricula, nuevoEstado);
            } else {
                int idAlumno = Integer.parseInt(request.getParameter("idAlumno"));
                int idPeriodo = Integer.parseInt(request.getParameter("idPeriodo"));
                Date fechaMatricula = sdf.parse(request.getParameter("fechaMatricula"));

                Matricula m = new Matricula(0, idAlumno, idPeriodo, fechaMatricula, "activo");
                matriculaDAO.insertar(m);
            }

            response.sendRedirect("matriculas");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

}