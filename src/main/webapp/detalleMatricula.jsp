<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Detalle de Matrículas</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container py-5">
    <div class="text-center mb-4">
        <h1 class="fw-bold text-primary">Detalle de Matrículas</h1>
        <p class="text-muted">Consulta los cursos asignados a cada matrícula y agrega nuevos</p>
    </div>
    <div class="card shadow-sm mb-5">
        <div class="card-header bg-primary text-white">
            <h4 class="mb-0"><i class="bi bi-list-ul me-2"></i> Lista de Detalles de Matrícula</h4>
        </div>
        <div class="card-body p-0">
            <table class="table table-hover table-bordered mb-0">
                <thead class="table-dark text-center">
                <tr>
                    <th>ID</th>
                    <th>Matrícula</th>
                    <th>Curso</th>
                    <th>Estado</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="d" items="${listaDetalles}">
                    <tr>
                        <td class="text-center">${d.idDetalle}</td>
                        <td class="text-center">${d.idMatricula}</td>
                        <td>
                            <c:forEach var="c" items="${listaCursos}">
                                <c:if test="${c.idCurso == d.idCurso}">
                                    ${c.nombreCurso}
                                </c:if>
                            </c:forEach>
                        </td>
                        <td>
                            <span class="badge
                                <c:if test='${d.estado == "matriculado"}'>bg-success</c:if>
                                <c:if test='${d.estado == "retirado"}'>bg-danger</c:if>">
                                    ${d.estado}
                            </span>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
    <div class="card shadow-sm">
        <div class="card-header bg-success text-white">
            <h4 class="mb-0"><i class="bi bi-plus-circle me-2"></i> Asignar Curso a Matrícula</h4>
        </div>
        <div class="card-body">
            <form action="detalleMatricula" method="post" class="row g-3">
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Matrícula</label>
                    <select name="idMatricula" class="form-select" required>
                        <c:forEach var="m" items="${listaMatriculas}">
                            <option value="${m.idMatricula}">
                                    ${m.idMatricula} -
                                <c:forEach var="a" items="${listaAlumnos}">
                                    <c:if test="${a.idAlumno == m.idAlumno}">
                                        ${a.nombres} ${a.apellidos}
                                    </c:if>
                                </c:forEach>
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Curso</label>
                    <select name="idCurso" class="form-select" required>
                        <c:forEach var="c" items="${listaCursos}">
                            <option value="${c.idCurso}">${c.nombreCurso}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-2">
                    <label class="form-label fw-semibold">Estado</label>
                    <select name="estado" class="form-select" required>
                        <option value="matriculado">Matriculado</option>
                        <option value="retirado">Retirado</option>
                    </select>
                </div>
                <div class="col-12 text-end">
                    <button type="submit" class="btn btn-success px-4">
                        <i class="bi bi-check-circle"></i> Asignar Curso
                    </button>
                </div>
            </form>
        </div>
    </div>

</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
