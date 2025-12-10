<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.citas.model.Usuario"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>MediPlus - Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #6366f1;
            --secondary: #8b5cf6;
            --dark: #0f172a;
            --light: #f8fafc;
        }
        * { font-family: 'Poppins', sans-serif; }
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            margin: 0;
        }
        .navbar {
            background: rgba(15, 23, 42, 0.95) !important;
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }
        .card-premium {
            background: rgba(255, 255, 255, 0.12);
            backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 20px;
            transition: all 0.4s ease;
        }
        .card-premium:hover {
            transform: translateY(-15px);
            box-shadow: 0 25px 50px rgba(0,0,0,0.4);
        }
        .icon-circle {
            width: 90px; height: 90px;
            background: rgba(255,255,255,0.15);
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            margin: 0 auto 20px;
        }
        .btn-glow {
            padding: 14px 30px;
            border-radius: 50px;
            font-weight: 600;
            letter-spacing: 1px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            transition: all 0.3s;
        }
        .btn-glow:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 40px rgba(0,0,0,0.5);
        }
    </style>
</head>
<body>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if(usuario == null) {
        response.sendRedirect("auth/login.jsp");
        return;
    }
%>

<nav class="navbar navbar-expand-lg navbar-dark fixed-top">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold fs-3" href="dashboard.jsp">
            MediPlus <i class="fas fa-heartbeat text-danger ms-2"></i>
        </a>
        <div class="d-flex align-items-center gap-4">
            <span class="text-white fw-medium">
                <i class="fas fa-user-circle"></i> <%= usuario.getNombre() %>
                <span class="badge bg-primary ms-2"><%= usuario.getRol().toUpperCase() %></span>
            </span>
            <a href="${pageContext.request.contextPath}/LogoutServlet" class="btn btn-outline-light rounded-pill px-4">
                <i class="fas fa-sign-out-alt"></i> Salir
            </a>
        </div>
    </div>
</nav>

<div class="container" style="padding-top: 120px;">
    <div class="text-center text-white mb-5">
        <h1 class="display-4 fw-bold">Bienvenido, <%= usuario.getNombre().split(" ")[0] %></h1>
        <p class="lead opacity-80">
            <%= new java.text.SimpleDateFormat("EEEE dd 'de' MMMM 'del' yyyy", new java.util.Locale("es","ES"))
                .format(new java.util.Date()) %>
        </p>
    </div>

    <% if("paciente".equals(usuario.getRol())) { %>
    <div class="row g-5 justify-content-center">
        <div class="col-lg-5">
            <div class="card-premium text-white">
                <div class="card-body text-center p-5">
                    <div class="icon-circle"><i class="fas fa-calendar-plus fa-3x"></i></div>
                    <h3 class="fw-bold">Agendar Cita</h3>
                    <p>Reserva con especialistas premium</p>
                    <a href="paciente/agendar.jsp" class="btn btn-light btn-glow">Nueva Cita</a>
                </div>
            </div>
        </div>
        <div class="col-lg-5">
            <div class="card-premium text-white">
                <div class="card-body text-center p-5">
                    <div class="icon-circle"><i class="fas fa-list-alt fa-3x"></i></div>
                    <h3 class="fw-bold">Mis Citas</h3>
                    <p>Historial y gestión</p>
                    <a href="paciente/mis_citas.jsp" class="btn btn-outline-light btn-glow">Ver Todas</a>
                </div>
            </div>
        </div>
    </div>
    <% } %>

    <% if("medico".equals(usuario.getRol())) { %>
    <div class="row g-5 justify-content-center">
        <div class="col-lg-6">
            <div class="card-premium text-white text-center p-5">
                <div class="icon-circle"><i class="fas fa-clock fa-3x text-warning"></i></div>
                <h3 class="fw-bold">Citas Pendientes</h3>
                <p>Revisar y confirmar solicitudes</p>
                <a href="medico/pendientes.jsp" class="btn btn-warning text-dark btn-glow">Ir a Pendientes</a>
            </div>
        </div>
    </div>
    <% } %>

    <% if("admin".equals(usuario.getRol())) { %>
    <div class="row g-5 justify-content-center">
        <div class="col-lg-6">
            <div class="card-premium text-white text-center p-5">
                <div class="icon-circle"><i class="fas fa-user-shield fa-4x text-danger"></i></div>
                <h2 class="fw-bold">Panel Administrador</h2>
                <p>Gestiona médicos y sistema</p>
                <a href="admin/crear_medico.jsp" class="btn btn-danger btn-glow px-5">Crear Médico</a>
            </div>
        </div>
    </div>
    <% } %>
</div>
</body>
</html>