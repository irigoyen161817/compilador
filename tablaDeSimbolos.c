#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include "tablaDeSimbolos.h"

//Nombre de cada tipo para imprimirlo. Mismo orden que el enum de nombresDeTipos.h
static char * nombresTipos[] = {"BOOLEANO", "CADENA", "CARACTER", "ENTERO", "REAL"};


TablaDeSimbolos nuevaTablaDeSimbolos() {
    TablaDeSimbolos tabla;
    tabla.indiceElementoLibre = 0;
    return tabla;
}

int insertaSimbolo(TablaDeSimbolos * tablaSimbolos, char * nombre, NombreDeTipoT tipo) {
    int posicionNueva;

    if (tablaSimbolos->indiceElementoLibre >= NUMERO_ELEMENTOS_TABLA) {
        printf("La tabla de simbolos esta llena, no se puede insertar %s\n", nombre);
        return -1;
    }

    if (buscaSimbolo(tablaSimbolos, nombre) != -1) {
        printf("La variable %s ya esta declarada\n", nombre);
        return -1;
    }

    posicionNueva = tablaSimbolos->indiceElementoLibre;
    tablaSimbolos->tabla[posicionNueva].nombre = nombre;
    tablaSimbolos->tabla[posicionNueva].tipo = tipo;
    tablaSimbolos->indiceElementoLibre++;
    return posicionNueva;
}

int buscaSimbolo(TablaDeSimbolos * tablaSimbolos, char * nombre) {
    int i;
    for (i = 0; i < tablaSimbolos->indiceElementoLibre; i++) {
        if (strcmp(tablaSimbolos->tabla[i].nombre, nombre) == 0) //es la misma variable
            return i;
    }
    return -1;
}

NombreDeTipoT consultaTipo(TablaDeSimbolos * tablaSimbolos, int posicion) {
    return tablaSimbolos->tabla[posicion].tipo;
}

int nuevoTemporal(TablaDeSimbolos * tablaSimbolos, NombreDeTipoT tipo) {
    static int contadorTemporales = 1;
    char * nombre = malloc(16);
    sprintf(nombre, "_T%d", contadorTemporales);
    contadorTemporales++;
    return insertaSimbolo(tablaSimbolos, nombre, tipo);
}

void imprimeTablaDeSimbolos(TablaDeSimbolos tablaSimbolos) {
    int i;
    printf("TABLA DE SIMBOLOS\n");
    for (i = 0; i < tablaSimbolos.indiceElementoLibre; i++) {
        printf("%d\t%s\t%s\n", i, tablaSimbolos.tabla[i].nombre, nombresTipos[tablaSimbolos.tabla[i].tipo]);
    }
}
