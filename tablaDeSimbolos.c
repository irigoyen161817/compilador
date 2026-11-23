#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include "tablaDeSimbolos.h"


TablaDeSimbolos nuevaTablaDeSimbolos() {
    TablaDeSimbolos tabla;
    tabla.indiceElementoLibre = 0;
    return tabla;
}

int insertaSimbolo(TablaDeSimbolos * tablaSimbolos, char * nombre, NombreDeTipoT tipo) {
    int i;
    int posicionNueva;

    if (tablaSimbolos->indiceElementoLibre >= NUMERO_ELEMENTOS_TABLA) {
        printf("La tabla de simbolos esta llena, no se puede insertar %s\n", nombre);
        return -1;
    }

    for (i = 0; i < tablaSimbolos->indiceElementoLibre; i++) {
        if (strcmp(tablaSimbolos->tabla[i].nombre, nombre) == 0) {
            printf("La variable %s ya esta declarada\n", nombre);
            return -1;
        }
    }

    posicionNueva = tablaSimbolos->indiceElementoLibre;
    tablaSimbolos->tabla[posicionNueva].nombre = nombre;
    tablaSimbolos->tabla[posicionNueva].tipo = tipo;
    tablaSimbolos->indiceElementoLibre++;
    return posicionNueva;
}

void imprimeTablaDeSimbolos(TablaDeSimbolos tablaSimbolos) {
    int i;
    printf("TABLA DE SIMBOLOS\n");
    for (i = 0; i < tablaSimbolos.indiceElementoLibre; i++) {
        printf("%d\t%s\t%d\n", i, tablaSimbolos.tabla[i].nombre, tablaSimbolos.tabla[i].tipo);
    }
}

ListaCadenas nuevoNodoCadena(char * nombre, ListaCadenas sig) {
    ListaCadenas nodo = malloc(sizeof(NodoCadena));
    if (nodo == NULL) {
        printf("No hay memoria para guardar %s\n", nombre);
        exit(1);
    }
    nodo->nombre = nombre;
    nodo->sig = sig;
    return nodo;
}
