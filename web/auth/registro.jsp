<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>MediPlus - Registro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%);
            min-height: 100vh;
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 24px;
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.4);
            max-width: 500px;
            width: 100%;
        }
        .card-header {
            background: linear-gradient(135deg, #6366f1, #8b5cf6);
            color: white;
            padding: 2rem;
            text-align: center;
            border-radius: 24px 24px 0 0;
        }
        .btn-premium {
            background: linear-gradient(135deg, #6366f1, #8b5cf6);
            border: none;
            padding: 14px;
            border-radius: 50px;
            font-weight: 600;
            box-shadow: 0 10px 30px rgba(99, 102, 241, 0.4);
        }
        .btn-premium:hover {
            transform: translateY(-4px);
            box-shadow: 0 15px 40px rgba(99, 102, 241, 0.6);
        }
        .form-control, .form-select {
            border-radius: 12px;
            padding: 12px 16px;
        }
    </style>
</head>
<body>
<div class="card">
    <div class="card-header">
        <h3><i class="fas fa-user-plus me-2"></i> Crear Cuenta</h3>
    </div>
    <div class="card-body p-5">
        <% if(request.getParameter("error") != null) { 
            String err = request.getParameter("error"); %>
            <div class="alert alert-danger">
                <% if("duplicate".equals(err)) { %>Correo o usuario ya existe<% } 
                   else if("pass".equals(err)) { %>Contraseña debe tener mínimo 8 caracteres<% } 
                   else { %>Error al registrar<% } %>
            </div>
        <% } %>
        <% if(request.getParameter("exito") != null) { %>
            <div class="alert alert-success">¡Registro exitoso! Ya puedes iniciar sesión</div>
        <% } %>
        <form action="../RegistroServlet" method="POST">
            <div class="mb-3">
                <label>Nombre completo</label>
                <input type="text" name="nombre" class="form-control" required>
            </div>
            <div class="mb-3">
                <label>Usuario</label>
                <input type="text" name="username" class="form-control" required minlength="4">
            </div>
            <div class="mb-3">
                <label>Correo</label>
                <input type="email" name="correo" class="form-control" required>
            </div>
            <div class="mb-3">
                <label>Contraseña</label>
                <input type="password" name="password" class="form-control" required minlength="8">
            </div>
            <div class="mb-3">
                <label>Teléfono</label>
                <input type="text" name="telefono" class="form-control">
            </div>
            <input type="hidden" name="rol" value="paciente">
            <button type="submit" class="btn btn-premium text-white w-100">Registrarme</button>
        </form>
        <hr>
        <div class="text-center">
            <a href="login.jsp" class="btn btn-link">Ya tengo cuenta</a>
        </div>
    </div>
</div>
</body>
</html>