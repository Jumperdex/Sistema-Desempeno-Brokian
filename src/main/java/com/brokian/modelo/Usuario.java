package com.brokian.modelo;
import java.io.Serializable;
public record Usuario(int id, String nombre, String usuario, String rol) implements Serializable {}
