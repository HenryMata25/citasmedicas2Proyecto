<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.citas.model.Usuario"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>MediPlus - Crear Médico</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #991b1b 0%, #7f1d1d 100%);
            min-height: 100vh;
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .card {
            background: rgba(255, 255, 255, 0.98);
            border-radius: 28px;
            box-shadow: 0 30px 80px rgba(0, 0, 0, 0.5);
            max-width: 550px;
            width: 100%;
            overflow: hidden;
        }
        .card-header {
            background: linear-gradient(135deg, #dc2626, #b91c1c);
            color: white;
            padding: 2.8rem 2rem;
            text-align: center;
        }
        .card-header h3 {
            margin: 0;
            font-weight: 700;
            font-size: 2.2rem;
        }
        .card-header p {
            margin: 10px 0 0;
            font-size: 1.2rem;
            opacity: 0.95;
        }
        .btn-premium {
            background: linear-gradient(135deg, #dc2626dc, #1c1cb9);
            border: none;
            padding: 16px;
            border-radius: 50px;
            font-weight: 600;
            letter-spacing: 0.8px;
            box-shadow: 0 12px 35px rgba(220, 38, 38, 0.5);
            transition: all 0.3s ease;
        }
        .btn-premium:hover {
            transform: translateY(-6px);
            box-shadow: 0 20px 50px rgba(220, 38, 38, 0.7);
        }
        .form-control, .form-select {
            border-radius: 16px;
            padding: 14px 18px;
            font-size: 1rem;
        }
        .form-control:focus {
            border-color: #dc2626;
            box-shadow: 0 0 0 0.3rem rgba(220, 38, 38, 0.25);
        }
    </style>
</head>
<body>
<%
    Usuario u = (Usuario) session.getAttribute("usuario");
    if(u == null || !"admin".equals(u.getRol())) {
        response.sendRedirect("../auth/login.jsp");
        return;
    }
%>

<div class="card">
    <div class="card-header">
        <h3>MediPlus</h3>
        <p>Crear Nuevo Médico</p>
    </div>
    <div class="card-body p-5">
        <% if(request.getParameter("exito") != null) { %>
            <div class="alert alert-success rounded-pill text-center">
                Médico creado exitosamente
            </div>
        <% } %>
        <% if(request.getParameter("error") != null) { %>
            <div class="alert alert-danger rounded-pill text-center">
                Error: el correo o usuario ya existe
            </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/CrearMedicoServlet" method="POST">
            <div class="mb-3">
                <label class="form-label fw-600">Nombre completo</label>
                <input type="text" name="nombre" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-600">Usuario</label>
                <input type="text" name="username" class="form-control" required minlength="4">
            </div>

            <div class="mb-3">
                <label class="form-label fw-600">Correo electrónico <span class="text-danger">*</span></label>
                <input type="email" name="correo" class="form-control" required placeholder="ejemplo@clinic.com">
                <small class="text-muted">El médico usará este correo para iniciar sesión</small>
            </div>

            <div class="mb-3">
                <label class="form-label fw-600">Contraseña</label>
                <input type="password" name="password" class="form-control" required minlength="8">
                <small class="text-muted">Mínimo 8 caracteres</small>
            </div>

            <div class="mb-3">
                <label class="form-label fw-600">Especialidad</label>
                <select name="especialidad" class="form-select" required>
                    <option value="">Seleccione especialidad</option>
                    <option>Cardiología</option>
                    <option>Pediatría</option>
                    <option>Dermatología</option>
                    <option>Ginecología</option>
                    <option>Oftalmología</option>
                    <option>Odontología</option>
                    <option>Traumatología</option>
                    <option>Neurología</option>
                    <option>Medicina General</option>
                </select>
            </div>

            <div class="mb-4">
                <label class="form-label fw-600">Teléfono (opcional)</label>
                <input type="text" name="telefono" class="form-control" placeholder="987654321">
            </div>

            <button type="submit" class="btn btn-premium text-white w-100">
                Crear Médico
            </button>
        </form>

        <hr class="my-4">
        <div class="text-center">
            <a href="../dashboard.jsp" class="btn btn-outline-secondary rounded-pill px-5">
                Volver 
            </a>
        </div>
    </div>
</div>
</body>
</html>