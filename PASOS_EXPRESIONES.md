# Expresiones aritméticas y asignación: plan de trabajo

Objetivo: que las expresiones aritméticas y la asignación generen cuádruplas,
distinguiendo entre entero y real.

Teoría: transparencias `PLtraspas-1.pdf`, Tema 7:

- pág. 196–197: código de tres direcciones y cuádruplas
- pág. 198–200: E.place, newtemp(), ejemplo `id := -id*(id+id)`
- pág. 201: asignación con tipos (regla 1) y gen()
- pág. 202–203: `+`, `*`, menos unario, paréntesis y `E -> id` con tipos

Idea clave: el compilador **no calcula valores**. Cada expresión lleva hacia
arriba su `place` (posición en la tabla de símbolos donde estará el valor en
ejecución) y su `tipo`. Las operaciones se apuntan como cuádruplas con `gen()`.

## Estado

| # | Paso | Quién | Estado |
|---|------|-------|--------|
| 0 | Acordar interfaz de `gen()` y del enum de operadores | los dos | hecho |
| 1 | `buscaSimbolo`, `consultaTipo`, `nuevoTemporal` en la tabla de símbolos | Alejandro | hecho |
| 2 | `ExpresionT` (place + tipo) en `%union` y `%type` | Alejandro | hecho |
| 3 | `operandoV: identificadorTK` (E -> id) y reglas de paso | Alejandro | hecho y probado |
| — | Tabla de cuádruplas: `gen`, `imprimeTablaDeCuadruplas`, `tc` | Javier | hecho |
| — | Enum: `COPIA`, `INTTOREAL` (los demás se añaden en los pasos 6 y 7) | Alejandro | hecho |
| 4 | Asignación `operandoV := expresionV` | Alejandro | hecho y probado (`pruebaAsignacion.alg`, `pruebaAsignacionError.alg`) |
| 5 | Literales numéricos | Alejandro | hecho y probado (`pruebaLiterales.alg`) |
| 6 | Operadores binarios `+ - * / div mod` | Alejandro | hecho y probado (`pruebaOperaciones.alg`, `pruebaOperacionesError.alg`) |
| 7 | Menos/más unario y paréntesis | Alejandro | hecho y probado (`pruebaUnarios.alg`, `pruebaUnariosError.alg`) |
| 8 | Prioridades y asociatividad (`%left`, `%prec`) | Alejandro | hecho y probado (`pruebaPrioridades.alg`); el `%prec` del menos unario se verá en el paso 7 |
| 9 | Programas de prueba de todo lo anterior | Alejandro | hecho (un `.alg` por paso; `programa3.alg` genera toda su parte aritmética) |

## Detalle de los pasos pendientes

### 4. Asignación (pág. 201, regla 1)

En `asignacionV: operandoV asignacionTK expresionV`:

- mismo tipo → `gen(&tc, COPIA, $3.place, -1, $1.place)`
- variable real y expresión entera → `gen(&tc, INTTOREAL, $3.place, -1, $1.place)`
- variable entera y expresión real → error y `YYABORT`

Prueba: `a := b` con los dos enteros debe generar una cuádrupla `COPIA`.

### 5. Literales numéricos

`exp_aV: literalEnteroTK | literalRealTK` necesitan un `place`. Decisión
propuesta: meter el literal en la tabla de símbolos como una entrada más
(nombre = el valor escrito con `sprintf`, tipo = ENTERO/REAL). Apuntarlo en
`DECISIONES.md`.

### 6. Operadores binarios (pág. 202–203)

Para cada operador: `nuevoTemporal`, y según los tipos de `$1` y `$3`:

- entero y entero → operación `_ENT`, resultado entero
- algún real → `INTTOREAL` del operando entero a un temporal, y operación
  `_REAL`, resultado real

Hacer una función auxiliar común para no repetir los cuatro casos en cada
operador. Decisiones a confirmar y apuntar en `DECISIONES.md`:

- `/` siempre da real (aunque los dos operandos sean enteros)
- `div` y `mod` solo admiten enteros

### 7. Unarios y paréntesis (pág. 203)

- `- exp_a` → temporal del mismo tipo y `MENOS_UNARIO_ENT` / `MENOS_UNARIO_REAL`
- `+ exp_a` → `$$ = $2`, no genera nada
- `( exp_a )` → `$$ = $2`, no genera nada

### 8. Prioridades

Ahora bison da 59 conflictos shift/reduce y 18 reduce/reduce. Sin
prioridades, `a - b * c` o `a - b - c` generan código equivocado. Añadir
(de menor a mayor prioridad):

```
%left masTK menosTK
%left porTK divisionTK divTK modTK
```

y una prioridad para el menos unario con `%prec` (solo anota la regla, no
cambia la producción).

### 9. Pruebas

Un `.alg` pequeño por paso, por ejemplo con `a, b: entero; c: real;`:

- `c := a + b` → debe aparecer `INTTOREAL`
- `a := c` → error de tipos
- `a := b - a * 2` → comprobar el orden de las cuádruplas
