package com.example.lab05.controller;


import com.example.lab05.model.Alumno;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import com.example.lab05.dao.AlumnoDAO;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;

import java.io.IOException;

@WebServlet("/alumnos")
public class AlumnoServlet extends HttpServlet {
    private AlumnoDAO alumnoDAO = new AlumnoDAO();
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Alumno> alumnos = alumnoDAO.listar();
            request.setAttribute("listaAlumnos", alumnos);
            request.getRequestDispatcher("alumnos.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String nombres = request.getParameter("nombres");
            String apellidos = request.getParameter("apellidos");
            String dni = request.getParameter("dni");
            String email = request.getParameter("email");

            Alumno nuevo = new Alumno(0, nombres, apellidos, dni, email);
            alumnoDAO.insertar(nuevo);

            response.sendRedirect("alumnos");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}