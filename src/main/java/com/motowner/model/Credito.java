package com.motowner.model;

public class Credito {
    private double valorMoto;
    private int cuotasEstandar = 72; 

    public Credito(double valorMoto) {
        this.valorMoto = valorMoto;
    }

    public double calcularCuotaSemanal() {
        return this.valorMoto / this.cuotasEstandar;
    }

    public double getValorMoto() { return valorMoto; }
    public void setValorMoto(double valorMoto) { this.valorMoto = valorMoto; }
}