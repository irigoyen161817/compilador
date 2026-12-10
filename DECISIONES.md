# Decisiones de diseño del compilador ProAlg

Decisiones tomadas por el grupo durante el desarrollo que no fija el enunciado
(o que se apartan de él). El enunciado pide documentar "las características
que se hayan acordado durante el desarrollo de las prácticas".

## 1. Los identificadores booleanos empiezan por `b_`

**Decisión:** toda variable de tipo booleano debe tener un nombre que empiece
por `b_` (por ejemplo `b_encontrado`). El scanner los reconoce con un token
propio, `identificadorBooleanoTK`:

```
identificadorBooleanoDR  b_({letraDR}|{cifraDR})+
```

**Motivo:** en la gramática del enunciado (4.1.4) `operando` aparece tanto en
`exp_a` como en `exp_b`. Al leer un identificador suelto, bison no puede saber
si es una expresión aritmética o booleana, lo que provoca conflictos
reduce/reduce. Distinguiéndolos desde el scanner, `exp_b` usa
`operando_booleano` (identificadorBooleanoTK) y `exp_a` usa `operando`
(identificadorTK), y el conflicto desaparece.

**Consecuencia:** una variable declarada como `booleano` sin el prefijo `b_`
no podrá usarse en expresiones booleanas.

## 2. Las variables temporales se llaman `_T1`, `_T2`, ...

**Decisión:** los temporales que crea `nuevoTemporal()` (el `newtemp()` de las
transparencias, Tema 7, págs. 198 y 202) se guardan en la tabla de símbolos
con nombres `_T1`, `_T2`, `_T3`, ...

**Motivo:** un identificador de ProAlg es `letra (letra | cifra)*`, así que
`T1` sería un nombre de variable válido. Si el programa declarase una
variable `T1`, el temporal no se podría insertar en la tabla de símbolos.
Ningún identificador puede empezar por `_`, por lo que `_T1` nunca choca con
una variable del usuario.

## 3. Los literales numéricos se guardan en la tabla de símbolos

**Decisión:** cuando una expresión aritmética contiene un literal (`2`,
`3.5`), se mete en la tabla de símbolos como una entrada más: el nombre es el
valor escrito como texto y el tipo es `ENTERO` o `REAL`. Si el mismo literal
aparece varias veces, se reutiliza la entrada que ya existe.

Los reales se escriben con `%f` (`2.0` queda `2.000000`). Como siempre
llevan punto, el real `2.0` no se confunde con el entero `2`.

**Motivo:** los operandos de una cuádrupla son posiciones de la tabla de
símbolos (Tema 7, págs. 198–200, `E.place`), no valores. Un literal necesita
una posición para poder ser operando, igual que los temporales `_T1`. Las
transparencias solo tratan `E -> id`, así que esta parte la decidimos
nosotros.

## 4. `/` siempre da real; `div` y `mod` solo admiten enteros

**Decisión:**

- `/` es la división real: el resultado es siempre `REAL`, aunque los dos
  operandos sean enteros (`7 / 2` da `3.5`). Los operandos enteros se
  convierten antes con `INTTOREAL`.
- `div` es la división entera y `mod` el resto: los dos operandos tienen que
  ser enteros y el resultado es `ENTERO`. Con un operando real se da un error.

**Motivo:** las transparencias (Tema 7, págs. 202–203) solo tratan `+` y `*`,
y el enunciado (4.1.4) solo dice que las normas son "las habituales". Seguimos
el convenio de Pascal, que encaja con los operadores que ya teníamos en el
enum (`DIV_REAL` para `/` y `DIV_ENT` para `div`).
