#ifndef TABLA_DE_CUADRUPLAS_H
#define TABLA_DE_CUADRUPLAS_H

#define NUMERO_ELEMENTOS_TABLA_CUADRUPLAS 200

#include <stdbool.h>
#include "literal.h"
#include "nombreDeOperadores.h"
#include "tablaDeSimbolos.h"

typedef struct elementoTablaCuadrupla
{
    NombreDeOperadorT operador;
    int indiceOperando1TS;
    int indiceOperando2TS;
    int indiceResultadoTS;

} ElementoTablaCuadrupla;

typedef struct tablaDeCuadruplas
{
    ElementoTablaCuadrupla tabla[NUMERO_ELEMENTOS_TABLA_CUADRUPLAS];
    int indiceElementoLibre;
} TablaDeCuadruplas;

TablaDeCuadruplas nuevaTablaDeCuadruplas(void);
int gen(TablaDeCuadruplas *tablaCuadruplas, NombreDeOperadorT operador, int indiceOperando1TS, int indiceOperando2TS, int indiceResultadoTS);
void imprimeTablaDeCuadruplas(TablaDeCuadruplas tablaCuadruplas);
void imprimeCodigoTresDirecciones(TablaDeCuadruplas tablaCuadruplas, TablaDeSimbolos tablaSimbolos);

#endif