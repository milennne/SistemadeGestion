package com.example.lab05.controller;


import com.example.lab05.dao.AlumnoDAO;
import com.example.lab05.dao.CursoDAO;
import com.example.lab05.dao.DetalleMatriculaDAO;
import com.example.lab05.dao.MatriculaDAO;
import com.example.lab05.model.Alumno;
import com.example.lab05.model.Curso;
import com.example.lab05.model.DetalleMatricula;
import com.example.lab05.model.Matricula;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/detalleMatricula")
public class DetalleMatriculaServlet extends HttpServlet {

    private DetalleMatriculaDAO detalleDAO = new DetalleMatriculaDAO();
    private MatriculaDAO matriculaDAO = new MatriculaDAO();
    private CursoDAO cursoDAO = new CursoDAO();
    private AlumnoDAO alumnoDAO = new AlumnoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<DetalleMatricula> detalles = detalleDAO.listar();
            List<Matricula> matriculas = matriculaDAO.listar();
            List<Curso> cursos = cursoDAO.listar();
            List<Alumno> alumnos = alumnoDAO.listar();

            request.setAttribute("listaDetalles", detalles);
            request.setAttribute("listaMatriculas", matriculas);
            request.setAttribute("listaCursos", cursos);
            request.setAttribute("listaAlumnos", alumnos);

            request.getRequestDispatcher("/detalleMatricula.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int idMatricula = Integer.parseInt(request.getParameter("idMatricula"));
            int idCurso = Integer.parseInt(request.getParameter("idCurso"));
            String estado = request.getParameter("estado");

            DetalleMatricula detalle = new DetalleMatricula(0, idMatricula, idCurso, estado);
            detalleDAO.insertar(detalle);

            response.sendRedirect("detalleMatricula");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}