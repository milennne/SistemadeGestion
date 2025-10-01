<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Gestión de Notas</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="css/styles.css">

</head>
<body class="bg-light">
<jsp:include page="/WEB-INF/navbar.jsp" />


<div class="container py-5">
    <div class="text-center mb-4">
        <h1 class="fw-bold text-primary">Gestión de Notas</h1>
        <p class="text-muted">Consulta las notas registradas y agrega nuevas</p>
    </div>
    <div class="card shadow-sm mb-5">
        <div class="card-header bg-primary text-white">
            <h4 class="mb-0"><i class="bi bi-pencil-square me-2"></i> Lista de Notas</h4>
        </div>
        <div class="card-body p-0">
            <table class="table table-hover table-bordered mb-0">
                <thead class="table-dark text-center">
                <tr>
                    <th>ID Nota</th>
                    <th>Alumno</th>
                    <th>Curso</th>
                    <th>Evaluación</th>
                    <th>Nota</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="n" items="${listaNotas}">
                    <tr>
                        <td class="text-center">${n.idNota}</td>
                        <td>
                            <c:forEach var="d" items="${listaDetalles}">
                                <c:if test="${d.idDetalle == n.idDetalle}">
                                    <c:forEach var="m" items="${listaMatriculas}">
                                        <c:if test="${m.idMatricula == d.idMatricula}">
                                            <c:forEach var="a" items="${listaAlumnos}">
                                                <c:if test="${a.idAlumno == m.idAlumno}">
                                                    ${a.nombres} ${a.apellidos}
                                                </c:if>
                                            </c:forEach>
                                        </c:if>
                                    </c:forEach>
                                </c:if>
                            </c:forEach>
                        </td>
                        <td>
                            <c:forEach var="d" items="${listaDetalles}">
                                <c:if test="${d.idDetalle == n.idDetalle}">
                                    <c:forEach var="c" items="${listaCursos}">
                                        <c:if test="${c.idCurso == d.idCurso}">
                                            ${c.nombreCurso}
                                        </c:if>
                                    </c:forEach>
                                </c:if>
                            </c:forEach>
                        </td>
                        <td>
                            <c:forEach var="e" items="${listaEvaluaciones}">
                                <c:if test="${e.idEvaluacion == n.idEvaluacion}">
                                    ${e.nombre} (${e.peso}%)
                                    <c:forEach var="c" items="${listaCursos}">
                                        <c:if test="${c.idCurso == e.idCurso}">
                                            - ${c.nombreCurso}
                                        </c:if>
                                    </c:forEach>
                                </c:if>
                            </c:forEach>
                        </td>
                        <td class="text-center">
                            <span class="badge
                                <c:if test='${n.nota >= 11}'>bg-success</c:if>
                                <c:if test='${n.nota < 11}'>bg-danger</c:if>">
                                    ${n.nota}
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
            <h4 class="mb-0"><i class="bi bi-plus-circle me-2"></i> Registrar Nueva Nota</h4>
        </div>
        <div class="card-body">
            <form action="notas" method="post" class="row g-3">
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Alumno</label>
                    <select name="idAlumno" class="form-select" required>
                        <c:forEach var="a" items="${listaAlumnos}">
                            <option value="${a.idAlumno}">${a.nombres} ${a.apellidos}</option>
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
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Evaluación</label>
                    <select name="idEvaluacion" class="form-select" required>
                        <c:forEach var="e" items="${listaEvaluaciones}">
                            <option value="${e.idEvaluacion}">
                                    ${e.nombre} (${e.peso}%)
                                <c:forEach var="c" items="${listaCursos}">
                                    <c:if test="${c.idCurso == e.idCurso}">
                                        - ${c.nombreCurso}
                                    </c:if>
                                </c:forEach>
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-2">
                    <label class="form-label fw-semibold">Nota</label>
                    <input type="number" step="0.01" name="nota" class="form-control" min="0" max="20" required>
                </div>

                <div class="col-md-2 d-flex align-items-end">
                    <button type="submit" class="btn btn-success w-100">
                        <i class="bi bi-check-circle"></i> Registrar
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
