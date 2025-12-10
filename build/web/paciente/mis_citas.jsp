<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.citas.model.Usuario"%>
<%@page import="com.citas.dao.CitaDAO"%>
<%@page import="com.citas.model.Cita"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Mis Citas</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <%
        Usuario usuario = (Usuario) session.getAttribute("usuario");
        if(usuario == null || !"paciente".equals(usuario.getRol())) {
            response.sendRedirect("../auth/login.jsp");
            return;
        }
        
        CitaDAO citaDAO = new CitaDAO();
        List<Cita> citas = citaDAO.listarPorPaciente(usuario.getId());
    %>

    <nav class="navbar navbar-dark bg-primary">
        <div class="container-fluid">
            <span class="navbar-brand"><i class="fas fa-list-alt"></i> Mis Citas</span>
            <div>
                <span class="navbar-text text-white me-3"><%= usuario.getNombre() %></span>
                <a href="${pageContext.request.contextPath}/LogoutServlet" class="btn btn-outline-light btn-sm">Salir</a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="row">
            <div class="col-12">
                <div class="card shadow">
                    <div class="card-header bg-success text-white">
                        <h4 class="mb-0"><i class="fas fa-calendar-check"></i> Historial de Citas</h4>
                    </div>
                    <div class="card-body">
                        <% if(citas.isEmpty()) { %>
                            <div class="alert alert-info text-center">
                                <i class="fas fa-info-circle fa-2x"></i><br>
                                Aún no tienes citas agendadas. 
                                <a href="agendar.jsp" class="btn btn-success mt-3">Agendar mi primera cita</a>
                            </div>
                        <% } else { %>
                            <div class="table-responsive">
                                <table class="table table-hover align-middle">
                                    <thead class="table-dark">
                                        <tr>
                                            <th>Fecha</th>
                                            <th>Hora</th>
                                            <th>Médico</th>
                                            <th>Especialidad</th>
                                            <th>Estado</th>
                                            <th>Acción</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for(Cita c : citas) { %>
                                            <tr>
                                                <td><strong><%= c.getFecha().toString() %></strong></td>
                                                <td><span class="badge bg-primary fs-6"><%= c.getHora().toString().substring(0,5) %></span></td>
                                                <td><i class="fas fa-user-md"></i> <%= c.getNombreMedico() %></td>
                                                <td><%= c.getEspecialidad() %></td>
                                                <td>
                                                    <% 
                                                        String estado = c.getEstado();
                                                        String color = "secondary";
                                                        if("confirmada".equals(estado)) color = "success";
                                                        else if("pendiente".equals(estado)) color = "warning";
                                                        else if("cancelada".equals(estado)) color = "danger";
                                                    %>
                                                    <span class="badge bg-<%= color %>"><%= estado.toUpperCase() %></span>
                                                </td>
                                                <td>
                                                    <% if("pendiente".equals(estado)) { %>
                                                        <button class="btn btn-danger btn-sm" onclick="cancelarCita(<%= c.getIdCita() %>)">
                                                            <i class="fas fa-times"></i> Cancelar
                                                        </button>
                                                    <% } else { %>
                                                        <span class="text-muted">—</span>
                                                    <% } %>
                                                </td>
                                            </tr>
                                        <% } %>
                                    </tbody>
                                </table>
                            </div>
                        <% } %>
                        
                        <div class="text-center mt-4">
                            <a href="agendar.jsp" class="btn btn-success btn-lg">
                                <i class="fas fa-plus"></i> Agendar Nueva Cita
                            </a>
                            <a href="../dashboard.jsp" class="btn btn-secondary btn-lg ms-3">
                                <i class="fas fa-home"></i> Volver al Inicio
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        function cancelarCita(idCita) {
            if(confirm("¿Estás seguro de cancelar esta cita?")) {
                window.location.href = "${pageContext.request.contextPath}/CancelarCitaServlet?id=" + idCita;
            }
        }
    </script>
</body>
</html>