<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <title>Lista de Alumnos</title>
    <link rel="stylesheet" href="css/styles.css">

</head>
<body class="bg-light">
<jsp:include page="/WEB-INF/navbar.jsp" />

<div class="container py-5">

    <div class="text-center mb-4">
        <h1 class="fw-bold text-primary">Gestión de Alumnos</h1>
    </div>

    <div class="card shadow-sm mb-5">
        <div class="card-header bg-primary text-white">
            <h4 class="mb-0">Lista de Alumnos</h4>
        </div>
        <div class="card-body p-0">
            <table class="table table-hover table-bordered mb-0">
                <thead class="table-dark text-center">
                <tr>
                    <th>ID</th>
                    <th>Nombres</th>
                    <th>Apellidos</th>
                    <th>DNI</th>
                    <th>Email</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="a" items="${listaAlumnos}">
                    <tr>
                        <td class="text-center">${a.idAlumno}</td>
                        <td>${a.nombres}</td>
                        <td>${a.apellidos}</td>
                        <td class="text-center">${a.dni}</td>
                        <td>${a.email}</td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Formulario de Registro -->
    <div class="card shadow-sm">
        <div class="card-header bg-success text-white">
            <h4 class="mb-0">Registrar Nuevo Alumno</h4>
        </div>
        <div class="card-body">
            <form action="alumnos" method="post" class="row g-3">
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Nombres</label>
                    <input type="text" name="nombres" class="form-control" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Apellidos</label>
                    <input type="text" name="apellidos" class="form-control" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">DNI</label>
                    <input type="text" name="dni" class="form-control" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Email</label>
                    <input type="email" name="email" class="form-control">
                </div>
                <div class="col-12 text-end">
                    <button type="submit" class="btn btn-success px-4">
                        <i class="bi bi-person-plus"></i> Registrar
                    </button>
                </div>
            </form>
        </div>
    </div>

</div>

<!-- Bootstrap Icons -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
