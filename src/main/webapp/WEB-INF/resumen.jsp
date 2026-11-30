<%@page contentType="text/html" pageEncoding="UTF-8" import="java.util.*,java.math.*,java.text.*"%>
<%! String h(String s){return s==null?"":s.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;").replace("\"","&quot;");} BigDecimal n(Map<String,String> f,String k){return new BigDecimal(Objects.toString(f.get(k),"0"));} String mx(BigDecimal n){return NumberFormat.getCurrencyInstance(new Locale("es","MX")).format(n);} String pct(BigDecimal a,BigDecimal b){return b.signum()==0?"Sin meta":a.multiply(BigDecimal.valueOf(100)).divide(b,1,RoundingMode.HALF_UP)+"%";} %>
<% List<Map<String,String>> filas=(List<Map<String,String>>)request.getAttribute("filas"); int mes=(Integer)request.getAttribute("mes"),anio=(Integer)request.getAttribute("anio");boolean reporte=Boolean.TRUE.equals(request.getAttribute("reporte"));Map<String,BigDecimal> total=new HashMap<>();String[] keys={"ventas","monto","presentes","faltas","llamadas","citas"};for(String k:keys)total.put(k,BigDecimal.ZERO);int activos=0;for(Map<String,String> f:filas){if(Boolean.parseBoolean(f.get("activo")))activos++;for(String k:keys)total.put(k,total.get(k).add(n(f,k)));}%>
<!DOCTYPE html><html lang="es"><head><meta charset="UTF-8"><title>Indicadores | Brokian</title><link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"><style>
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
     .sidebar{overflow-y:auto} @media print{.sidebar,.filtros{display:none!important} main{margin:0!important;padding:0!important}}  .metric{background:white;border:1px solid #e2e8f0;border-radius:16px;padding:20px;box-shadow:0 4px 18px #08254409;height:100%}.metric i{color:#159c83;float:right}.metric h3{font-weight:700;margin-top:12px;overflow-wrap:anywhere}.visual{background:white;border-radius:16px;padding:22px;border:1px solid #e2e8f0;height:100%}.track{height:10px;background:#e8eef4;border-radius:10px;overflow:hidden}.fill{height:100%;background:#17b99b;border-radius:10px}.chartbars{display:flex;align-items:end;gap:12px;height:190px}.barcol{flex:1;text-align:center;min-width:0}.bar{background:#17b99b;border-radius:6px 6px 0 0;min-height:2px;margin:auto;width:65%}.donut{width:150px;height:150px;border-radius:50%;display:grid;place-items:center;margin:20px auto}.donut span{background:white;border-radius:50%;width:112px;height:112px;display:grid;place-items:center;font-weight:700;font-size:22px}.report-tabs button{margin:4px}.report-tabs .active{background:#082544;color:white}@media(max-width:900px){main{margin-left:0!important;padding:15px!important}} @media print{.report-tabs,.export{display:none!important}} </style><meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/mobile.css">
<script defer src="${pageContext.request.contextPath}/js/mobile.js"></script>
</head><body><aside class="sidebar">

    <img src="img/brokian.png" class="logo" alt="Logo Brokian">

    <div class="menu-title">MENÚ PRINCIPAL</div>

    <a href="dashboard.jsp" class="<%=reporte?"":"active"%>">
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
<% if(request.getAttribute("asesorId")==null){ %><a href="reportes.jsp" class="<%=reporte?"active":""%>">
        <i class="fa-solid fa-file-lines"></i>
        Reportes
    </a><% } %>

    <div class="menu-title">SESIÓN</div>

    <a href="#" onclick="document.getElementById('logoutForm').submit(); return false;">
        <i class="fa-solid fa-right-from-bracket"></i>
        Cerrar sesión
    </a><form id="logoutForm" method="post" action="${pageContext.request.contextPath}/logout" style="display:none"></form>

<% if(((com.brokian.modelo.Usuario)session.getAttribute("usuarioAutenticado")).rol().equals("ADMIN")){ %><a href="usuarios"><i class="fa-solid fa-user-gear"></i> Usuarios</a><% } %><a href="mi-cuenta"><i class="fa-solid fa-key"></i> Mi cuenta</a></aside><main style="margin-left:250px;padding:30px"><h1><%=reporte?"Reportes":request.getAttribute("asesorId")!=null?"Mi desempeño":"Dashboard"%></h1><p><%=request.getAttribute("asesorId")!=null?"Indicadores personales":"Indicadores de la sucursal"%> · <%=mes%>/<%=anio%></p><form class="filtros row g-2 mb-4" method="get"><div class="col-auto"><label>Mes</label><select name="mes" class="form-select"><% for(int i=1;i<=12;i++){%><option value="<%=i%>" <%=i==mes?"selected":""%>><%=i%></option><%}%></select></div><div class="col-auto"><label>Año</label><input name="anio" type="number" min="2000" max="2100" value="<%=anio%>" class="form-control"></div><div class="col-auto align-self-end"><button class="btn btn-success">Consultar</button> <%if(reporte){%><button type="button" class="btn btn-outline-secondary" onclick="window.print()">Imprimir / PDF</button><%}%></div></form>
<% if(!reporte){ %><div class="row g-3 mb-4"><% String[] labels={"Ventas registradas","Monto vendido (MXN)","Asistencias","Faltas","Llamadas","Citas realizadas"};for(int i=0;i<keys.length;i++){%><div class="col-md-4"><div class="metric"><i class="fa-solid fa-chart-simple"></i><small><%=labels[i]%></small><h3><%=i==1?mx(total.get(keys[i])):total.get(keys[i])%></h3></div></div><%}%><div class="col-md-4"><div class="metric"><small>Empleados activos actualmente</small><h3><%=activos%></h3></div></div><div class="col-md-4"><div class="metric"><small>Asistencia sobre registros</small><h3><%=pct(total.get("presentes"),total.get("presentes").add(total.get("faltas")))%></h3></div></div></div>
<div class="row g-3 mb-4"><div class="col-lg-8"><section class="visual"><h2 class="h5">Evolución de ventas</h2><p class="text-muted">Últimos seis meses · ventas registradas</p><% List<Integer> serie=(List<Integer>)request.getAttribute("tendencia"); List<String> periodos=(List<String>)request.getAttribute("periodos"); int max=Math.max(1,Collections.max(serie)); %><div class="chartbars"><%for(int i=0;i<serie.size();i++){%><div class="barcol"><strong><%=serie.get(i)%></strong><div class="bar" style="height:<%=150.0*serie.get(i)/max%>px"></div><small><%=periodos.get(i)%></small></div><%}%></div></section></div><div class="col-lg-4"><section class="visual"><h2 class="h5">Asistencia</h2><% BigDecimal base=total.get("presentes").add(total.get("faltas")); double ap=base.signum()==0?0:100*total.get("presentes").doubleValue()/base.doubleValue(); %><div class="donut" style="background:conic-gradient(#17b99b <%=ap%>%, <%=base.signum()==0?"#e8eef4":"#ef7777"%> 0)"><span><%=base.signum()==0?"Sin datos":pct(total.get("presentes"),base)%></span></div><p>Presentes y retardos: <%=total.get("presentes")%> · Faltas: <%=total.get("faltas")%></p></section></div></div>
<div class="row g-3 mb-4"><div class="col-lg-6"><section class="visual"><h2 class="h5">Metas mensuales</h2><%String[] mk={"ventas","monto","llamadas","citas"};String[] ml={"Ventas","Monto vendido","Llamadas","Citas realizadas"};for(int i=0;i<mk.length;i++){BigDecimal a=BigDecimal.ZERO,b=BigDecimal.ZERO;for(Map<String,String> f:filas){BigDecimal m=n(f,"meta_"+mk[i]);if(m.signum()>0){b=b.add(m);a=a.add(n(f,mk[i]));}}double w=b.signum()==0?0:Math.min(100,100*a.doubleValue()/b.doubleValue());%><div class="mt-3"><div class="d-flex justify-content-between"><span><%=ml[i]%></span><strong><%=pct(a,b)%></strong></div><div class="track"><div class="fill" style="width:<%=w%>%"></div></div></div><%}%><small class="text-muted">Solo empleados con meta asignada.</small></section></div><div class="col-lg-6"><section class="visual"><h2 class="h5">Ranking de asesores</h2><%List<Map<String,String>> ranking=new ArrayList<>(filas);ranking.sort((a,b)->n(b,"ventas").compareTo(n(a,"ventas")));double top=ranking.isEmpty()?1:Math.max(1,n(ranking.get(0),"ventas").doubleValue());for(Map<String,String> f:ranking.subList(0,Math.min(5,ranking.size()))){%><div class="mt-3"><div class="d-flex justify-content-between"><span><%=h(f.get("empleado"))%></span><strong><%=n(f,"ventas")%></strong></div><div class="track"><div class="fill" style="width:<%=100*n(f,"ventas").doubleValue()/top%>%"></div></div></div><%}%><%if(ranking.isEmpty()){%><p>Sin empleados registrados.</p><%}%></section></div></div><a class="btn btn-brokian" href="reportes?mes=<%=mes%>&anio=<%=anio%>">Consultar reportes detallados</a><% }else{ %>
<div class="visual mb-4"><h2 class="h5">Centro de análisis</h2><p>Selecciona un tipo de reporte y filtra por empleado.</p><div class="report-tabs"><button class="btn btn-outline-secondary active" onclick="tipo('todos',this)">General</button><button class="btn btn-outline-secondary" onclick="tipo('comercial',this)">Comercial</button><button class="btn btn-outline-secondary" onclick="tipo('rh',this)">Recursos Humanos</button><button class="btn btn-outline-secondary" onclick="tipo('actividad',this)">Productividad</button></div><div class="d-flex gap-2 mt-3"><input id="buscar" class="form-control" placeholder="Buscar empleado" oninput="filtrar()"><button class="btn btn-outline-success export" onclick="csv()">Exportar CSV</button></div></div>
<h2 class="h4">Desempeño por empleado</h2><div class="table-responsive bg-white p-3"><table id="reporteTabla" class="table table-striped"><thead><tr><th>Empleado</th><th>Ventas / avance</th><th>Monto / avance</th><th>Asistencias</th><th>Faltas</th><th>Llamadas / avance</th><th>Citas / avance</th></tr></thead><tbody><%for(Map<String,String> f:filas){%><tr><td><%=h(f.get("empleado"))%></td><td><%=n(f,"ventas")%> / <%=pct(n(f,"ventas"),n(f,"meta_ventas"))%></td><td><%=mx(n(f,"monto"))%> / <%=pct(n(f,"monto"),n(f,"meta_monto"))%></td><td><%=n(f,"presentes")%></td><td><%=n(f,"faltas")%></td><td><%=n(f,"llamadas")%> / <%=pct(n(f,"llamadas"),n(f,"meta_llamadas"))%></td><td><%=n(f,"citas")%> / <%=pct(n(f,"citas"),n(f,"meta_citas"))%></td></tr><%}%></tbody></table></div><p class="text-muted">Las ventas canceladas no cuentan. Las asistencias incluyen retardos. Los empleados activos se muestran al día de hoy.</p><% } %></main><script>let seleccion='todos';const grupos={todos:[0,1,2,3,4,5,6],comercial:[0,1,2],rh:[0,3,4],actividad:[0,5,6]};function tipo(t,b){seleccion=t;document.querySelectorAll('.report-tabs button').forEach(x=>x.classList.toggle('active',x===b));document.querySelectorAll('#reporteTabla tr').forEach(r=>Array.from(r.cells).forEach((c,i)=>c.hidden=!grupos[t].includes(i)));}function filtrar(){let q=document.getElementById('buscar').value.toLowerCase();document.querySelectorAll('#reporteTabla tbody tr').forEach(r=>r.hidden=!r.cells[0].textContent.toLowerCase().includes(q));}function csv(){let rows=Array.from(document.querySelectorAll('#reporteTabla tr')).filter(r=>!r.hidden).map(r=>Array.from(r.cells).filter(c=>!c.hidden).map(c=>{let v=c.textContent.trim();if(/^[=+@-]/.test(v))v="'"+v;return '"'+v.replace(/"/g,'""')+'"';}).join(','));let u=URL.createObjectURL(new Blob(['\ufeff'+rows.join('\r\n')],{type:'text/csv;charset=utf-8'}));let a=document.createElement('a');a.href=u;a.download='reporte-brokian.csv';a.click();setTimeout(()=>URL.revokeObjectURL(u),1000);}</script></body></html>