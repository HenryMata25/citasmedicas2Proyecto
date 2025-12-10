<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>MediPlus - Iniciar Sesión</title>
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
            max-width: 500px;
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
            letter-spacing: 0.5px;
        }
        .card-header p {
            margin: 10px 0 0;
            font-size: 600 1.2rem 'Poppins', sans-serif;
            opacity: 0.95;
        }
        .btn-premium {
            background: linear-gradient(135deg, #dc2626, #b91c1c);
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
        .form-control {
            border-radius: 16px;
            padding: 14px 18px;
            border: 1.5px solid #e2e8f0;
            font-size: 1rem;
        }
        .form-control:focus {
            border-color: #dc2626;
            box-shadow: 0 0 0 0.3rem rgba(220, 38,  38, 0.25);
        }
        .link-registro {
            color: #dc2626;
            font-weight: 600;
        }
        .link-registro:hover {
            color: #991b1b;
            text-decoration: underline;
        }
    </style>
</head>
<body>
<div class="card">
    <div class="card-header">
        <h3>MediPlus</h3>
        <p>Iniciar Sesión</p>
    </div>
    <div class="card-body p-5">
        <% if(request.getParameter("error") != null) { %>
            <div class="alert alert-danger rounded-pill text-center">
                Correo o contraseña incorrectos
            </div>
        <% } %>
        <% if(request.getParameter("logout") != null) { %>
            <div class="alert alert-success rounded-pill text-center">
                Sesión cerrada correctamente
            </div>
        <% } %>

        <form action="../LoginServlet" method="POST">
            <div class="mb-4">
                <label class="form-label fw-500">Correo electrónico</label>
                <input type="email" name="correo" class="form-control" required autofocus>
            </div>
            <div class="mb-4">
                <label class="form-label fw-500">Contraseña</label>
                <input type="password" name="password" class="form-control" required minlength="8">
            </div>
            <button type="submit" class="btn btn-premium text-white w-100">
                Ingresar
            </button>
        </form>

        <div class="text-center mt-4">
            <a href="registro.jsp" class="link-registro">
                Crear nueva cuenta
            </a>
        </div>
    </div>
</div>
</body>
</html>