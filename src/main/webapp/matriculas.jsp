<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Gestión de Matrículas</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="css/styles.css">

</head>
<body class="bg-light">
<jsp:include page="/WEB-INF/navbar.jsp" />


<div class="container py-5">
    <div class="text-center mb-4">
        <h1 class="fw-bold text-primary">Gestión de Matrículas</h1>
        <p class="text-muted">Consulta las matrículas registradas y agrega nuevas</p>
    </div>
    <div class="card shadow-sm mb-5">
        <div class="card-header bg-primary text-white">
            <h4 class="mb-0"><i class="bi bi-journal-bookmark-fill me-2"></i> Lista de Matrículas</h4>
        </div>
        <div class="card-body p-0">
            <table class="table table-hover table-bordered mb-0">
                <thead class="table-dark text-center">
                <tr>
                    <th>ID</th>
                    <th>Alumno</th>
                    <th>Periodo</th>
                    <th>Fecha</th>
                    <th>Estado</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="m" items="${listaMatriculas}">
                    <tr>
                        <td class="text-center">${m.idMatricula}</td>
                        <td>
                            <c:forEach var="a" items="${listaAlumnos}">
                                <c:if test="${a.idAlumno == m.idAlumno}">
                                    ${a.nombres} ${a.apellidos}
                                </c:if>
                            </c:forEach>
                        </td>
                        <td>
                            <c:forEach var="p" items="${listaPeriodos}">
                                <c:if test="${p.idPeriodo == m.idPeriodo}">
                                    ${p.nombrePeriodo}
                                </c:if>
                            </c:forEach>
                        </td>
                        <td class="text-center">${m.fechaMatricula}</td>
                        <td class="text-center">
                            <form action="matriculas" method="post" class="d-inline">
                                <input type="hidden" name="action" value="updateEstado">
                                <input type="hidden" name="idMatricula" value="${m.idMatricula}">
                                <select name="nuevoEstado" class="form-select d-inline w-auto" onchange="this.form.submit()">
                                    <option value="activo" ${m.estado == "activo" ? "selected" : ""}>Activo</option>
                                    <option value="retirado" ${m.estado == "retirado" ? "selected" : ""}>Retirado</option>
                                    <option value="anulado" ${m.estado == "anulado" ? "selected" : ""}>Anulado</option>
                                </select>
                            </form>
                        </td>

                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
    <div class="card shadow-sm">
        <div class="card-header bg-success text-white">
            <h4 class="mb-0"><i class="bi bi-plus-circle me-2"></i> Registrar Nueva Matrícula</h4>
        </div>
        <div class="card-body">
            <form action="matriculas" method="post" class="row g-3">
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Alumno</label>
                    <select name="idAlumno" class="form-select" required>
                        <c:forEach var="a" items="${listaAlumnos}">
                            <option value="${a.idAlumno}">${a.nombres} ${a.apellidos}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Periodo</label>
                    <select name="idPeriodo" class="form-select" required>
                        <c:forEach var="p" items="${listaPeriodos}">
                            <option value="${p.idPeriodo}">${p.nombrePeriodo}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-2">
                    <label class="form-label fw-semibold">Fecha</label>
                    <input type="date" name="fechaMatricula" class="form-control" required>
                </div>
                <div class="col-12 text-end">
                    <button type="submit" class="btn btn-success px-4">
                        <i class="bi bi-check-circle"></i> Registrar Matrícula
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
