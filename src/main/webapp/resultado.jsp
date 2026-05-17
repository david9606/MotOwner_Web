<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>MotOwner - Resultado</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background-color: #f8fafc; margin: 0; padding: 0; }
        .navbar { background-color: #0052cc; padding: 15px 30px; color: white; font-weight: bold; font-size: 20px; }
        .container { max-width: 500px; margin: 50px auto; padding: 20px; }
        .card { background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); border-top: 5px solid #0052cc; text-align: center; }
        .monto-box { background-color: #f0f7ff; border: 1px solid #bfdbfe; padding: 20px; border-radius: 8px; margin: 20px 0; }
        .monto-valor { font-size: 32px; font-weight: bold; color: #0052cc; }
    </style>
</head>
<body>
    <div class="navbar">MotOwner - Financiación</div>
    <div class="container">
        <div class="card">
            <h2>¡Simulación Exitosa!</h2>
            <p>Hola <strong><%= request.getAttribute("atributoCliente") %></strong>, tus cuotas quedan así:</p>
            <div class="monto-box">
                <div class="monto-valor">$ <%= request.getAttribute("atributoCuota") %> COPs</div>
                <div style="font-size: 12px; color: #0052cc; font-weight: bold;">PAGOS SEMANALES (PLAN 72 CUOTAS)</div>
            </div>
            <a href="index.jsp" style="color: #64748b; text-decoration: none;">← Volver</a>
        </div>
    </div>
</body>
</html>