<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.citas.model.Usuario"%>
<%@page import="com.citas.dao.CitaDAO"%>
<%@page import="com.citas.model.Cita"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Citas Pendientes - Médico</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background: #f8f9fa; }
        .card-cita { transition: all 0.3s; }
        .card-cita:hover { transform: translateY(-5px); box-shadow: 0 10px 20px rgba(0,0,0,0.1)!important; }
    </style>
</head>
<body>
    <%
        Usuario usuario = (Usuario) session.getAttribute("usuario");
        if(usuario == null || !"medico".equals(usuario.getRol())) {
            response.sendRedirect("../auth/login.jsp");
            return;
        }
        
        CitaDAO citaDAO = new CitaDAO();
        List<Cita> citas = citaDAO.listarPorMedico(usuario.getId());
    %>

    <!-- Navbar -->
    <nav class="navbar navbar-dark bg-info shadow">
        <div class="container-fluid">
            <span class="navbar-brand">
                <i class="fas fa-calendar-check"></i> Citas Pendientes
            </span>
            <div>
                <span class="navbar-text text-white me-3">
                    Dr. <%= usuario.getNombre() %>
                </span>
                <a href="${pageContext.request.contextPath}/LogoutServlet" 
                   class="btn btn-outline-light btn-sm">
                    <i class="fas fa-sign-out-alt"></i> Salir
                </a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="card shadow">
            <div class="card-header bg-info text-white text-center">
                <h3 class="mb-0"><i class="fas fa-stethoscope"></i> Citas Solicitadas por Pacientes</h3>
            </div>
            <div class="card-body">
                <% if(citas.isEmpty()) { %>
                    <div class="alert alert-success text-center p-5">
                        <i class="fas fa-check-circle fa-4x mb-3 text-success"></i>
                        <h4>¡Felicidades! No tienes citas pendientes</h4>
                        <p class="text-muted">Todo está al día</p>
                    </div>
                <% } else { %>
                    <div class="row g-4">
                        <% for(Cita c : citas) { %>
                            <div class="col-md-6 col-lg-4">
                                <div class="card border-primary shadow-sm card-cita h-100">
                                    <div class="card-header bg-primary text-white">
                                        <h6 class="mb-0">
                                            <i class="fas fa-user"></i> <%= c.getNombrePaciente() %>
                                        </h6>
                                    </div>
                                    <div class="card-body">
                                        <p class="mb-2"><strong>Fecha:</strong> <%= c.getFecha() %></p>
                                        <p class="mb-2"><strong>Hora:</strong> 
                                            <span class="badge bg-dark"><%= c.getHora().toString().substring(0,5) %></span>
                                        </p>
                                        <p class="mb-3">
                                            <strong>Estado:</strong> 
                                            <span class="badge bg-<%= "pendiente".equals(c.getEstado()) ? "warning" : 
                                                                     ("confirmada".equals(c.getEstado()) ? "success" : "danger") %>">
                                                <%= c.getEstado().toUpperCase() %>
                                            </span>
                                        </p>

                                        <% if("pendiente".equals(c.getEstado())) { %>
                                            <div class="d-grid gap-2">
                                                <a href="${pageContext.request.contextPath}/ConfirmarCitaServlet?id=<%= c.getIdCita() %>&accion=aceptar" 
                                                   class="btn btn-success btn-sm">
                                                    <i class="fas fa-check"></i> Aceptar Cita
                                                </a>
                                                <a href="${pageContext.request.contextPath}/ConfirmarCitaServlet?id=<%= c.getIdCita() %>&accion=rechazar" 
                                                   class="btn btn-danger btn-sm">
                                                    <i class="fas fa-times"></i> Rechazar
                                                </a>
                                            </div>
                                        <% } else { %>
                                            <div class="text-center text-muted fst-italic">
                                                <small>Cita ya procesada</small>
                                            </div>
                                        <% } %>
                                    </div>
                                </div>
                            </div>
                        <% } %>
                    </div>
                <% } %>

                <div class="text-center mt-5">
                    <a href="../dashboard.jsp" class="btn btn-secondary btn-lg">
                        <i class="fas fa-home"></i> Volver
                    </a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>