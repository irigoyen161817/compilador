#ifndef EXPRESION_H
#define EXPRESION_H

#include "nombresDeTipos.h"

// E.place y E.type de las transparencias (Tema 7, pag. 201)
typedef struct expresionT {
    int place;            // posicion en la tabla de simbolos donde queda el valor
    NombreDeTipoT tipo;   // tipo de la expresion
} ExpresionT;

#endif
