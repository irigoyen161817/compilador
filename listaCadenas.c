#include <stdlib.h>
#include <stdio.h>
#include "listaCadenas.h"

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
