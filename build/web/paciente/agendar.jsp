<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.citas.model.Usuario"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Agendar Cita</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <style>
        .hora-btn { width: 120px; margin: 5px; }
        .hora-btn.btn-primary { background-color: #0d6efd; color: white; }
    </style>
</head>
<body class="bg-light">
    <%
        Usuario usuario = (Usuario) session.getAttribute("usuario");
        if(usuario == null || !"paciente".equals(usuario.getRol())) {
            response.sendRedirect("../auth/login.jsp");
            return;
        }
    %>

    <nav class="navbar navbar-dark bg-primary mb-4">
        <div class="container-fluid">
            <span class="navbar-brand">Agendar Cita</span>
            <a href="${pageContext.request.contextPath}/LogoutServlet" class="btn btn-outline-light btn-sm">Salir</a>
        </div>
    </nav>

    <div class="container">
        <div class="card shadow">
            <div class="card-header bg-success text-white">
                <h4>Agendar Nueva Cita</h4>
            </div>
            <div class="card-body">
                <% if(request.getParameter("exito") != null) { %>
                    <div class="alert alert-success">Cita agendada con éxito</div>
                <% } %>
                <% if(request.getParameter("error") != null) { %>
                    <div class="alert alert-danger">El horario ya no está disponible</div>
                <% } %>

                <form action="${pageContext.request.contextPath}/AgendarCitaServlet" method="POST">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label>Especialidad</label>
                            <select name="especialidad" id="especialidad" class="form-select" onchange="cargarMedicos()" required>
                                <option value="">-- Seleccione especialidad --</option>
                                <option value="Medicina General">Medicina General</option>
                                <option value="Odontología">Odontología</option>
                                <option value="Dermatología">Dermatología</option>
                                <option value="Pediatría">Pediatría</option>
                                <option value="Cardiología">Cardiología</option>
                                <option value="Oftalmología">Oftalmología</option>
                                <option value="Ginecología">Ginecología</option>
                            </select>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label>Médico</label>
                            <select name="idMedico" id="medicos" class="form-select" onchange="cargarHorarios()" required>
                                <option value="">-- Primero seleccione especialidad --</option>
                            </select>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label>Fecha</label>
                            <input type="date" name="fecha" id="fecha" class="form-control" 
                                   min="<%= java.time.LocalDate.now().plusDays(1) %>" onchange="cargarHorarios()" required>
                        </div>

                        <div class="col-md-12 mb-3">
                            <label>Motivo</label>
                            <textarea name="motivo" class="form-control" rows="3" required></textarea>
                        </div>

                        <div class="mb-4">
                            <h5>Horarios disponibles</h5>
                            <div id="horarios" class="d-flex flex-wrap">
                                <small class="text-muted">Selecciona médico y fecha para ver horarios</small>
                            </div>
                        </div>

                        <div class="text-center">
                            <button type="submit" class="btn btn-success btn-lg">Confirmar Cita</button>
                            <a href="../dashboard.jsp" class="btn btn-secondary btn-lg ms-3">Volver</a>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
        function cargarMedicos() {
            const especialidad = document.getElementById("especialidad").value;
            const select = document.getElementById("medicos");
            
            if (!especialidad) {
                select.innerHTML = "<option value=''>-- Primero seleccione especialidad --</option>";
                return;
            }

            const iframe = document.createElement("iframe");
            iframe.style.display = "none";
            iframe.src = "${pageContext.request.contextPath}/ListarMedicosServlet?especialidad=" + encodeURIComponent(especialidad);
            iframe.onload = function() {
                const doc = iframe.contentDocument || iframe.contentWindow.document;
                select.innerHTML = doc.body.innerHTML;
                document.body.removeChild(iframe);
            };
            document.body.appendChild(iframe);
        }

        function cargarHorarios() {
            const fecha = document.getElementById("fecha").value;
            const idMedico = document.getElementById("medicos").value;
            const div = document.getElementById("horarios");

            if (!fecha || !idMedico) {
                div.innerHTML = '<small class="text-muted">Selecciona médico y fecha para ver horarios</small>';
                return;
            }

            const horarios = ["08:00","08:30","09:00","09:30","10:00","10:30","11:00","11:30",
                             "14:00","14:30","15:00","15:30","16:00","16:30","17:00"];

            div.innerHTML = "";
            horarios.forEach(h => {
                const btn = document.createElement("button");
                btn.type = "button";
                btn.className = "btn btn-outline-primary hora-btn";
                btn.textContent = h;
                btn.onclick = () => {
                    document.querySelectorAll(".hora-btn").forEach(b => b.classList.remove("btn-primary"));
                    btn.classList.add("btn-primary");
                    let input = document.getElementById("horaInput");
                    if (!input) {
                        input = document.createElement("input");
                        input.type = "hidden";
                        input.name = "hora";
                        input.id = "horaInput";
                        document.querySelector("form").appendChild(input);
                    }
                    input.value = h + ":00";
                };
                div.appendChild(btn);
            });
        }

        document.getElementById("especialidad").addEventListener("change", cargarMedicos);
    </script>
</body>
</html>