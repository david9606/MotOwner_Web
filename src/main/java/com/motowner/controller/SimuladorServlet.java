package com.motowner.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.motowner.model.Credito;

@WebServlet("/SimuladorServlet")
public class SimuladorServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String nombreCliente = request.getParameter("txtNombre");
        String valorMotoStr = request.getParameter("txtValorMoto");
        
        double valorMoto = 0;
        if (valorMotoStr != null && !valorMotoStr.trim().isEmpty()) {
            valorMoto = Double.parseDouble(valorMotoStr);
        }
        
        Credito simulacion = new Credito(valorMoto);
        double cuotaCalculada = simulacion.calcularCuotaSemanal();
        
        request.setAttribute("atributoCliente", nombreCliente);
        request.setAttribute("atributoCuota", Math.round(cuotaCalculada));
        
        request.getRequestDispatcher("resultado.jsp").forward(request, response);
    }
}