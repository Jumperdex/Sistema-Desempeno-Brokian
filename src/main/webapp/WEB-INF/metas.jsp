<%@page contentType="text/html" pageEncoding="UTF-8" import="java.util.*"%>
<%! String dinero(String v){return java.text.NumberFormat.getCurrencyInstance(new java.util.Locale("es","MX")).format(new java.math.BigDecimal(v));} String h(String s){return s==null?"":s.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;").replace("\"","&quot;").replace("'","&#39;");} %>
<% List<Map<String,String>> filas=(List<Map<String,String>>)request.getAttribute("filas"), empleados=(List<Map<String,String>>)request.getAttribute("empleados"); boolean editar=Boolean.TRUE.equals(request.getAttribute("editar")); String csrf=(String)session.getAttribute("csrfIndicadores"); Map<String,String> actual=new HashMap<>(); for(Map<String,String> f:filas)if(f.get("id").equals(request.getParameter("editar")))actual=f; %>
<!DOCTYPE html><html lang="es"><head><meta charset="UTF-8"><title>Metas | Brokian</title><link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"><style>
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
    </style><meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/mobile.css">
<script defer src="${pageContext.request.contextPath}/js/mobile.js"></script>
</head><body><aside class="sidebar">

    <img src="img/brokian.png" class="logo" alt="Logo Brokian">

    <div class="menu-title">MENÚ PRINCIPAL</div>

    <a href="dashboard.jsp">
        <i class="fa-solid fa-chart-line"></i>
        Dashboard
    </a>

    <% if(request.getAttribute("asesorId")==null){ %><a href="empleados" >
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

<% if(((com.brokian.modelo.Usuario)session.getAttribute("usuarioAutenticado")).rol().equals("ADMIN")){ %><a href="usuarios"><i class="fa-solid fa-user-gear"></i> Usuarios</a><% } %><a href="mi-cuenta"><i class="fa-solid fa-key"></i> Mi cuenta</a></aside><main style="margin-left:250px;padding:30px"><h1>Metas</h1><% if("1".equals(request.getParameter("eliminado"))){ %><div class="alert alert-success">Registro eliminado.</div><% } else if("dependencias".equals(request.getParameter("eliminarError"))){ %><div class="alert alert-warning">No se puede eliminar: existen registros o usuarios relacionados. Elimina o desvincula primero esas referencias.</div><% } else if("1".equals(request.getParameter("eliminarError"))){ %><div class="alert alert-warning">No se pudo eliminar el registro; verifica que exista.</div><% } %><% if(request.getParameter("ok")!=null){ %><div class="alert alert-success">Registro guardado.</div><% } if(request.getParameter("error")!=null){ %><div class="alert alert-danger">Revisa los datos; puede existir un registro duplicado.</div><% } if(editar){ %><form method="post" class="card p-4 mb-4"><input type="hidden" name="csrf" value="<%=h(csrf)%>"><input type="hidden" name="id" value="<%=h(actual.getOrDefault("id","0"))%>"><div class="row g-3"><div class="col-md-4"><label>Empleado</label><select name="empleado_id" class="form-select" required><option value="">Selecciona</option><% for(Map<String,String> e:empleados){ %><option value="<%=h(e.get("id"))%>" <%=e.get("id").equals(actual.get("empleado_id"))?"selected":""%>><%=h(e.get("nombre")+" "+e.get("apellido"))%></option><% } %></select></div><div class="col-md-4"><label>Mes</label><input class="form-control" type="number" name="mes" value='<%=h(actual.getOrDefault("mes",String.valueOf(java.time.LocalDate.now().getMonthValue())))%>' min="0" required></div><div class="col-md-4"><label>Año</label><input class="form-control" type="number" name="anio" value='<%=h(actual.getOrDefault("anio",String.valueOf(java.time.LocalDate.now().getYear())))%>' min="0" required></div><div class="col-md-4"><label>Meta ventas</label><input class="form-control" type="number" name="meta_ventas" value='<%=h(actual.getOrDefault("meta_ventas","0"))%>' min="0" required></div><div class="col-md-4"><label>Meta monto</label><input class="form-control" type="text" inputmode="decimal" data-money name="meta_monto" value='<%=h(actual.getOrDefault("meta_monto","0"))%>' required></div><div class="col-md-4"><label>Meta llamadas</label><input class="form-control" type="number" name="meta_llamadas" value='<%=h(actual.getOrDefault("meta_llamadas","0"))%>' min="0" required></div><div class="col-md-4"><label>Meta citas</label><input class="form-control" type="number" name="meta_citas" value='<%=h(actual.getOrDefault("meta_citas","0"))%>' min="0" required></div></div><div class="mt-3"><button class="btn btn-success">Guardar</button> <a class="btn btn-outline-secondary" href="metas">Nuevo / cancelar</a></div></form><% } %><div class="table-responsive bg-white p-3"><table class="table table-striped"><thead><tr><th>Empleado</th><th>Mes</th><th>Año</th><th>Meta ventas</th><th>Meta monto</th><th>Meta llamadas</th><th>Meta citas</th><th>Ventas realizadas</th><th>Cumplimiento ventas</th><th>Monto / avance</th><th>Llamadas / avance</th><th>Citas realizadas / avance</th><th>Acciones</th></tr></thead><tbody><% for(Map<String,String> f:filas){ %><tr><td><%=h(f.get("empleado"))%></td><td><%=h(f.get("mes"))%></td><td><%=h(f.get("anio"))%></td><td><%=h(f.get("meta_ventas"))%></td><td><%=dinero(f.get("meta_monto"))%></td><td><%=h(f.get("meta_llamadas"))%></td><td><%=h(f.get("meta_citas"))%></td><td><%=h(f.get("realizadas"))%></td><td><%=Integer.parseInt(f.get("meta_ventas"))==0?"Sin meta":String.format(java.util.Locale.ROOT,"%.1f%%",100.0*Integer.parseInt(f.get("realizadas"))/Integer.parseInt(f.get("meta_ventas")))%></td><td><%=dinero(f.get("monto_realizado"))%> / <%=Double.parseDouble(f.get("meta_monto"))==0?"Sin meta":String.format(java.util.Locale.ROOT,"%.1f%%",100.0*Double.parseDouble(f.get("monto_realizado"))/Double.parseDouble(f.get("meta_monto")))%></td><td><%=h(f.get("llamadas_realizadas"))%> / <%=Double.parseDouble(f.get("meta_llamadas"))==0?"Sin meta":String.format(java.util.Locale.ROOT,"%.1f%%",100.0*Double.parseDouble(f.get("llamadas_realizadas"))/Double.parseDouble(f.get("meta_llamadas")))%></td><td><%=h(f.get("citas_realizadas"))%> / <%=Double.parseDouble(f.get("meta_citas"))==0?"Sin meta":String.format(java.util.Locale.ROOT,"%.1f%%",100.0*Double.parseDouble(f.get("citas_realizadas"))/Double.parseDouble(f.get("meta_citas")))%></td><td><% if(editar){ %><a class="btn btn-sm btn-outline-primary" href="metas?editar=<%=h(f.get("id"))%>">Editar</a><% } %><% if("ADMIN".equals(((com.brokian.modelo.Usuario)session.getAttribute("usuarioAutenticado")).rol())){ %><form method="post" action="<%=request.getContextPath()%>/eliminar-registro" class="d-inline-block mt-1" onsubmit="return confirm('Eliminar permanentemente este registro?');"><input type="hidden" name="modulo" value="metas"><input type="hidden" name="id" value="<%=h(f.get("id"))%>"><input type="hidden" name="csrf" value="<%=csrf%>"><button type="submit" class="btn btn-sm btn-outline-danger">Eliminar</button></form><% } %></td></tr><% } %></tbody></table></div></main><script src="js/moneda.js"></script></body></html>