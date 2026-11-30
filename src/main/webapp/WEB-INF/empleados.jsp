<%@page import="java.util.*,com.brokian.modelo.Empleado"%>
<%! String h(String s){return s==null?"":s.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;").replace("\"","&quot;").replace("'","&#39;");} %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Brokian Performance | Empleados</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <style>
        body {
            margin: 0;
            background: #f4f7fb;
            font-family: "Segoe UI", sans-serif;
            color: #102a4c;
        }

        .sidebar {
            position: fixed;
            top: 0;
            left: 0;
            width: 250px;
            height: 100vh;
            padding: 25px 18px;
            background: #082544;
            color: white;
        }

        .logo {
            display: block;
            width: 175px;
            margin: 0 auto 35px;
            background: white;
            border-radius: 8px;
            padding: 8px;
        }

        .menu-title {
            margin: 20px 12px 10px;
            color: #93a9be;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 1px;
        }

        .sidebar a {
            display: flex;
            align-items: center;
            gap: 13px;
            margin-bottom: 8px;
            padding: 13px 15px;
            border-radius: 9px;
            color: #dce7f1;
            text-decoration: none;
            transition: 0.2s;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #17c9a8;
            color: white;
        }

        .sidebar i {
            width: 20px;
            text-align: center;
        }

        .main {
            margin-left: 250px;
            padding: 30px;
        }

        .panel {
            background: white;
            border-radius: 16px;
            padding: 25px;
            box-shadow: 0 8px 25px rgba(15, 42, 76, 0.08);
        }

        .btn-brokian {
            background: #17c9a8;
            color: white;
            border: none;
        }

        .btn-brokian:hover {
            background: #11aa8e;
            color: white;
        }

        .status-active {
            display: inline-block;
            background: #dff7eb;
            color: #15824f;
            padding: 6px 10px;
            border-radius: 20px;
            font-weight: 600;
        }

        .table thead th {
            color: #52677d;
            font-size: 14px;
        }

        @media (max-width: 900px) {
            .sidebar {
                position: relative;
                width: 100%;
                height: auto;
            }

            .main {
                margin-left: 0;
            }
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/mobile.css">
<script defer src="${pageContext.request.contextPath}/js/mobile.js"></script>
</head>

<body>

<aside class="sidebar">

    <img src="img/brokian.png" class="logo" alt="Logo Brokian">

    <div class="menu-title">MENÚ PRINCIPAL</div>

    <a href="dashboard.jsp">
        <i class="fa-solid fa-chart-line"></i>
        Dashboard
    </a>

    <% if(request.getAttribute("asesorId")==null){ %><a href="empleados" class="active">
        <i class="fa-solid fa-users"></i>
        Empleados
    </a><% } %>

    <a href="asistencia.jsp">
        <i class="fa-solid fa-calendar-check"></i>
        Asistencia
    </a>

    <a href="ventas.jsp">
        <i class="fa-solid fa-dollar-sign"></i>
        Ventas
    </a>

    <a href="metas.jsp">
        <i class="fa-solid fa-bullseye"></i>
        Metas
    </a>

    <a href="llamadas"><i class="fa-solid fa-phone"></i> Llamadas</a>
<a href="citas"><i class="fa-solid fa-calendar"></i> Citas</a>
<% if(request.getAttribute("asesorId")==null){ %><a href="vacaciones"><i class="fa-solid fa-umbrella-beach"></i> Vacaciones</a><% } %>
<% if(request.getAttribute("asesorId")==null){ %><a href="bajas"><i class="fa-solid fa-user-minus"></i> Bajas</a><% } %>
<% if(request.getAttribute("asesorId")==null){ %><a href="reportes.jsp">
        <i class="fa-solid fa-file-lines"></i>
        Reportes
    </a><% } %>

    <div class="menu-title">SESIÓN</div>

    <a href="#" onclick="document.getElementById('logoutForm').submit(); return false;">
        <i class="fa-solid fa-right-from-bracket"></i>
        Cerrar sesión
    </a><form id="logoutForm" method="post" action="${pageContext.request.contextPath}/logout" style="display:none"></form>

<% if(((com.brokian.modelo.Usuario)session.getAttribute("usuarioAutenticado")).rol().equals("ADMIN")){ %><a href="usuarios"><i class="fa-solid fa-user-gear"></i> Usuarios</a><% } %><a href="mi-cuenta"><i class="fa-solid fa-key"></i> Mi cuenta</a></aside>

<% List<Empleado> lista=(List<Empleado>)request.getAttribute("empleados"); boolean editar=Boolean.TRUE.equals(request.getAttribute("editar")); String csrf=h((String)session.getAttribute("csrfEmpleados")); %>
<main class="main">
<h1 class="fw-bold">Empleados</h1><% if("1".equals(request.getParameter("eliminado"))){ %><div class="alert alert-success">Registro eliminado.</div><% } else if("dependencias".equals(request.getParameter("eliminarError"))){ %><div class="alert alert-warning">No se puede eliminar: existen registros o usuarios relacionados. Elimina o desvincula primero esas referencias.</div><% } else if("1".equals(request.getParameter("eliminarError"))){ %><div class="alert alert-warning">No se pudo eliminar el registro; verifica que exista.</div><% } %><p class="text-muted">Administración y seguimiento del personal</p>
<% if(request.getParameter("ok")!=null){ %><div class="alert alert-success">Cambios guardados.</div><% } if(request.getParameter("error")!=null){ %><div class="alert alert-danger">Revisa los campos ingresados.</div><% } %>
<div class="row g-4 mb-4"><div class="col-md-4"><div class="panel">Total de empleados<h2><%=lista.size()%></h2></div></div><div class="col-md-4"><div class="panel">Empleados activos<h2><%=lista.stream().filter(Empleado::activo).count()%></h2></div></div><div class="col-md-4"><div class="panel">Áreas registradas<h2><%=lista.stream().map(Empleado::area).filter(Objects::nonNull).filter(x->!x.isBlank()).distinct().count()%></h2></div></div></div>
<% if(editar){ %><div class="panel mb-4"><h4>Nuevo empleado</h4><form method="post" action="empleados" class="row g-2"><input type="hidden" name="csrf" value="<%=csrf%>"><input type="hidden" name="accion" value="guardar"><input type="hidden" name="id" value="0">
<div class="col-md-4"><label>Nombre<input class="form-control" name="nombre" maxlength="100" required></label></div>
<div class="col-md-4"><label>Apellido<input class="form-control" name="apellido" maxlength="100" required></label></div>
<div class="col-md-4"><label>Correo<input class="form-control" name="correo" maxlength="150" ></label></div>
<div class="col-md-4"><label>Teléfono<input class="form-control" name="telefono" maxlength="20" ></label></div>
<div class="col-md-4"><label>Puesto<input class="form-control" name="puesto" maxlength="80" required></label></div>
<div class="col-md-4"><label>Área<input class="form-control" name="area" maxlength="80" required></label></div>
<div><button class="btn btn-brokian">Guardar empleado</button></div></form></div><% } %>
<div class="panel"><h4>Listado de empleados</h4><input class="form-control mb-3" placeholder="Buscar empleado" id="buscar"><div class="table-responsive"><table class="table align-middle"><thead><tr><th>ID</th><th>Nombre</th><th>Puesto</th><th>Área</th><th>Estado</th><th>Acciones</th></tr></thead><tbody id="filas">
<% for(Empleado e:lista){ %><tr><td><%=e.id()%></td><td><%=h(e.nombre())%> <%=h(e.apellido())%></td><td><%=h(e.puesto())%></td><td><%=h(e.area())%></td><td><%=e.activo()?"Activo":"Inactivo"%></td><td><% if(editar){ %><details><summary>Editar</summary><form method="post" action="empleados"><input type="hidden" name="csrf" value="<%=csrf%>"><input type="hidden" name="accion" value="guardar"><input type="hidden" name="id" value="<%=e.id()%>">
<label>Nombre<input class="form-control" name="nombre" maxlength="100" value="<%=h(e.nombre())%>" required></label>
<label>Apellido<input class="form-control" name="apellido" maxlength="100" value="<%=h(e.apellido())%>" required></label>
<label>Correo<input class="form-control" name="correo" maxlength="150" value="<%=h(e.correo())%>" ></label>
<label>Teléfono<input class="form-control" name="telefono" maxlength="20" value="<%=h(e.telefono())%>" ></label>
<label>Puesto<input class="form-control" name="puesto" maxlength="80" value="<%=h(e.puesto())%>" required></label>
<label>Área<input class="form-control" name="area" maxlength="80" value="<%=h(e.area())%>" required></label>
<button class="btn btn-brokian mt-2">Guardar</button></form></details><form method="post" action="empleados"><input type="hidden" name="csrf" value="<%=csrf%>"><input type="hidden" name="id" value="<%=e.id()%>"><button class="btn btn-outline-secondary btn-sm mt-2" name="accion" value="<%=e.activo()?"desactivar":"activar"%>"><%=e.activo()?"Desactivar":"Activar"%></button></form><% }else{ %>Solo consulta<% } %><% if("ADMIN".equals(((com.brokian.modelo.Usuario)session.getAttribute("usuarioAutenticado")).rol())){ %><form method="post" action="<%=request.getContextPath()%>/eliminar-registro" class="d-inline-block mt-1" onsubmit="return confirm('Eliminar permanentemente este registro?');"><input type="hidden" name="modulo" value="empleados"><input type="hidden" name="id" value="<%=e.id()%>"><input type="hidden" name="csrf" value="<%=csrf%>"><button type="submit" class="btn btn-sm btn-outline-danger">Eliminar</button></form><% } %></td></tr><% } %></tbody></table></div><% if(lista.isEmpty()){ %><p>No hay empleados registrados.</p><% } %></div></main><script>document.getElementById('buscar').addEventListener('input',function(){let q=this.value.toLowerCase();document.querySelectorAll('#filas tr').forEach(r=>r.hidden=!r.textContent.toLowerCase().includes(q));});</script></body></html>