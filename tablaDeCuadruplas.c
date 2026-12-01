#include <stdio.h>
#include "tablaDeCuadruplas.h"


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
        printf("%d\t%d\t%d\t%d\t%d\n", i,
               tablaCuadruplas.tabla[i].operador,
               tablaCuadruplas.tabla[i].indiceOperando1TS,
               tablaCuadruplas.tabla[i].indiceOperando2TS,
               tablaCuadruplas.tabla[i].indiceResultadoTS);
    }
}
