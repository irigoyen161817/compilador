#include <stdio.h>
#include "tablaDeCuadruplas.h"

static char * nombresOperadores[] = {
    "SUMA_ENT", "SUMA_REAL", "RESTA_ENT", "RESTA_REAL", "MULT_ENT", "MULT_REAL",
    "DIV_REAL", "DIV_ENT", "COPIA", "INTTOREAL", "MOD",
    "MENOS_UNARIO_ENT", "MENOS_UNARIO_REAL"
};

//Como se escribe cada operador al imprimir. Mismo orden que el enum de nombreDeOperadores.h
static char * simbolosOperadores[] = {
    "+", "+", "-", "-", "*", "*",
    "/", "div", "", "inttoreal", "mod",
    "-", "-"
};


TablaDeCuadruplas nuevaTablaDeCuadruplas() {
    TablaDeCuadruplas tabla;
    tabla.indiceElementoLibre = 0;
    return tabla;
}

int gen(TablaDeCuadruplas * tablaCuadruplas, NombreDeOperadorT operador, int indiceOperando1TS, int indiceOperando2TS, int indiceResultadoTS) {
    int posicionNueva;

    if (tablaCuadruplas->indiceElementoLibre >= NUMERO_ELEMENTOS_TABLA_CUADRUPLAS) {
        printf("La tabla de cuadruplas esta llena, no se puede generar la cuadrupla\n");
        return -1;
    }

    posicionNueva = tablaCuadruplas->indiceElementoLibre;
    tablaCuadruplas->tabla[posicionNueva].operador = operador;
    tablaCuadruplas->tabla[posicionNueva].indiceOperando1TS = indiceOperando1TS;
    tablaCuadruplas->tabla[posicionNueva].indiceOperando2TS = indiceOperando2TS;
    tablaCuadruplas->tabla[posicionNueva].indiceResultadoTS = indiceResultadoTS;
    tablaCuadruplas->indiceElementoLibre++;
    return posicionNueva;
}

void imprimeTablaDeCuadruplas(TablaDeCuadruplas tablaCuadruplas) {
    int i;
    printf("TABLA DE CUADRUPLAS\n");
    for (i = 0; i < tablaCuadruplas.indiceElementoLibre; i++) {
        printf("%d\t%-10s\t%d\t%d\t%d\n", i,
               nombresOperadores[tablaCuadruplas.tabla[i].operador],
               tablaCuadruplas.tabla[i].indiceOperando1TS,
               tablaCuadruplas.tabla[i].indiceOperando2TS,
               tablaCuadruplas.tabla[i].indiceResultadoTS);
    }
}

//Imprime cada cuadrupla como codigo de tres direcciones (x := y op z),
//con los nombres de la tabla de simbolos en vez de sus posiciones
void imprimeCodigoTresDirecciones(TablaDeCuadruplas tablaCuadruplas, TablaDeSimbolos tablaSimbolos) {
    int i;
    ElementoTablaCuadrupla c;
    printf("CODIGO DE TRES DIRECCIONES\n");
    for (i = 0; i < tablaCuadruplas.indiceElementoLibre; i++) {
        c = tablaCuadruplas.tabla[i];
        char * resultado = tablaSimbolos.tabla[c.indiceResultadoTS].nombre;
        char * op1 = tablaSimbolos.tabla[c.indiceOperando1TS].nombre;
        char * simbolo = simbolosOperadores[c.operador];

        //copia: x := y
        if (c.operador == COPIA)
            printf("%d\t%s := %s\n", i, resultado, op1);
        //un operando: x := op y
        else if (c.indiceOperando2TS == -1)
            printf("%d\t%s := %s %s\n", i, resultado, simbolo, op1);
        //dos operandos: x := y op z
        else
            printf("%d\t%s := %s %s %s\n", i, resultado, op1, simbolo,
                   tablaSimbolos.tabla[c.indiceOperando2TS].nombre);
    }
}
