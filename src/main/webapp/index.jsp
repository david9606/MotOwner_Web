<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>MotOwner - Simulador de Créditos</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background-color: #f8fafc; color: #1a202c; margin: 0; padding: 0; }
        .navbar { background-color: #0052cc; padding: 15px 30px; color: white; font-weight: bold; font-size: 20px; }
        .container { max-width: 500px; margin: 50px auto; padding: 20px; }
        .card { background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); border-top: 5px solid #0052cc; }
        h2 { margin-top: 0; color: #0052cc; }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 8px; font-weight: 600; }
        input[type="text"], input[type="number"] { width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box; }
        .btn-enviar { background-color: #0052cc; color: white; padding: 12px; border: none; border-radius: 6px; width: 100%; font-weight: bold; cursor: pointer; }
    </style>
</head>
<body>
    <div class="navbar">MotOwner - Financiación</div>
    <div class="container">
        <div class="card">
            <h2>Simulador de Cuotas</h2>
            <form action="SimuladorServlet" method="POST">
                <div class="form-group">
                    <label for="txtNombre">Nombre Completo del Cliente:</label>
                    <input type="text" id="txtNombre" name="txtNombre" required>
                </div>
                <div class="form-group">
                    <label for="txtValorMoto">Valor de la Motocicleta ($):</label>
                    <input type="number" id="txtValorMoto" name="txtValorMoto" required>
                </div>
                <button type="submit" class="btn-enviar">Calcular Cuota Semanal</button>
            </form>
        </div>
    </div>
</body>
</html>