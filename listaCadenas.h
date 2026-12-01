#ifndef LISTA_CADENAS_H
#define LISTA_CADENAS_H

typedef struct nodoCadena {
    char* nombre;
    struct nodoCadena* sig;
} NodoCadena, *ListaCadenas;

ListaCadenas nuevoNodoCadena(char * nombre, ListaCadenas sig);

#endif
