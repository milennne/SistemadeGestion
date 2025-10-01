<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<html>
<head>
    <title>Gestión de Periodos Académicos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="css/styles.css">

</head>
<body class="bg-light">
<jsp:include page="/WEB-INF/navbar.jsp" />

<div class="container py-5">
    <div class="text-center mb-4">
        <h1 class="fw-bold text-primary">Gestión de Periodos Académicos</h1>
        <p class="text-muted">Consulta los periodos registrados y agrega nuevos</p>
    </div>
    <div class="card shadow-sm mb-5">
        <div class="card-header bg-primary text-white">
            <h4 class="mb-0"><i class="bi bi-calendar3 me-2"></i> Lista de Periodos</h4>
        </div>
        <div class="card-body p-0">
            <table class="table table-hover table-bordered mb-0">
                <thead class="table-dark text-center">
                <tr>
                    <th>ID</th>
                    <th>Nombre</th>
                    <th>Fecha Inicio</th>
                    <th>Fecha Fin</th>
                    <th>Estado</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="p" items="${listaPeriodos}">
                    <tr>
                        <td class="text-center">${p.idPeriodo}</td>
                        <td>${p.nombrePeriodo}</td>
                        <td class="text-center">
                            <fmt:formatDate value="${p.fechaInicio}" pattern="yyyy-MM-dd"/>
                        </td>
                        <td class="text-center">
                            <fmt:formatDate value="${p.fechaFin}" pattern="yyyy-MM-dd"/>
                        </td>
                        <td class="text-center">
                            <span class="badge
                                <c:if test='${p.estado == "activo"}'>bg-success</c:if>
                                <c:if test='${p.estado == "inactivo"}'>bg-secondary</c:if>">
                                    ${p.estado}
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
            <h4 class="mb-0"><i class="bi bi-plus-circle me-2"></i> Registrar Nuevo Periodo</h4>
        </div>
        <div class="card-body">
            <form action="periodos" method="post" class="row g-3">
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Nombre del Periodo</label>
                    <input type="text" name="nombrePeriodo" class="form-control" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label fw-semibold">Fecha Inicio</label>
                    <input type="date" name="fechaInicio" class="form-control" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label fw-semibold">Fecha Fin</label>
                    <input type="date" name="fechaFin" class="form-control" required>
                </div>
                <div class="col-md-2">
                    <label class="form-label fw-semibold">Estado</label>
                    <input type="text" class="form-control" value="Activo" disabled>
                    <input type="hidden" name="estado" value="activo">
                </div>
                <div class="col-12 text-end">
                    <button type="submit" class="btn btn-success px-4">
                        <i class="bi bi-check-circle"></i> Registrar Periodo
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
