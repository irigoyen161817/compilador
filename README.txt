COMPILADOR DE PROALG
Autores: Alejandro Irigoyen y Javier Ibarra

1. QUE HACE NUESTRO COMPILADOR

- Reconoce lexica y sintacticamente programas ProAlg completos (los tres ejemplos del enunciado se analizan sin errores).

- Tabla de simbolos: guarda las variables declaradas en var...fvar y en ent/sal con su tipo (entero, real, booleano, caracter, cadena). Ademas guarda los temporales que genera (_T1, _T2...) y los literales usados.

- Expresiones aritmeticas y asignacion, con generacion de cuadruplas:
    * operadores binarios + - * / div mod
    * menos y mas unario y parentesis
    * prioridad y asociatividad de los operadores
    * comprobacion de tipos y conversion inttoreal cuando se mezclan entero y real (tambien en la asignacion real := entero)

- Errores semanticos que detecta (se para en el primero):
    * variable no declarada
    * tipos incompatibles en la asignacion
    * operandos de tipo no valido (div y mod solo enteros, operadores aritmeticos solo numericos)

- Salida: imprime por pantalla la tabla de simbolos, la tabla de cuadruplas y el mismo codigo escrito como codigo de tres direcciones (con nombres de variables), para que sea facil de leer.

2. CARACTERISTICAS DEL LEXICO Y LA GRAMATICA

LEXICO (scanner.l)

- Las palabras reservadas no distinguen mayusculas y minusculas (algoritmo, ALGORITMO y Algoritmo son la misma). Como "y", "o" y "no" son palabras reservadas, no se pueden usar como nombres de variable.

- Identificadores booleanos: toda variable booleana debe empezar por b_ (por ejemplo b_fin). El scanner la devuelve con un token propio (identificadorBooleanoTK), distinto del de los demas identificadores. Asi bison sabe si un identificador va en una expresion booleana o en una aritmetica, lo que quita conflictos de la gramatica.

- Literales:
    * entero: cifras, con exponente opcional (12, 1e3)
    * real: con parte decimal y/o exponente (3.5, 2.0e-3) o un entero terminado en r (5r)
    * caracter entre comillas dobles ("a"), cadena entre comillas simples ('hola')
    * verdadero y falso

- Los comentarios { ... } se devuelven como token (la gramatica los usa para {Prec: ...} y {Post: ...}).

- Un caracter que no pertenece al lenguaje da el mensaje "ERROR: caracter no reconocido".

GRAMATICA (parser.y)

- Es la gramatica del enunciado con las acciones semanticas anadidas. El unico cambio en las producciones es el de los booleanos (ver decisiones de diseno).

- Prioridad de operadores, de menor a mayor:
    o
    y
    no
    + -            (asociativos a izquierdas)
    * / div mod    (asociativos a izquierdas)
    - y + unarios  (con %prec, la maxima prioridad)

- Bison avisa de 11 conflictos shift/reduce y 18 reduce/reduce. Vienen de la propia gramatica del enunciado (exp_a y exp_b comparten partes) y no se pueden quitar sin cambiar producciones. Aun asi, las expresiones aritmeticas se traducen bien (se ve en pruebaExpresiones.alg).

DECISIONES DE DISENO

- Booleanos con b_ (acordado con el profesor): en la gramatica del enunciado operando aparece tanto en exp_a como en exp_b, y al leer un identificador bison no sabe si es aritmetico o booleano (conflictos reduce/reduce). Por eso cambiamos la gramatica: exp_b usa operando_booleano (identificadores que empiezan por b_) y exp_a usa operando. Una variable booleana sin b_ no puede usarse en una expresion booleana.

- Los temporales se llaman _T1, _T2... Ningun identificador de ProAlg puede empezar por _, asi que nunca chocan con una variable del usuario.

- Los literales numericos se guardan en la tabla de simbolos (el nombre es su valor), porque los operandos de una cuadrupla son posiciones de la tabla. Si un literal se repite se reutiliza la misma entrada. Los reales se escriben con 6 decimales (2.0 queda 2.000000) para no confundirse con el entero 2.

- / es siempre division real (7 / 2 da 3.5); los operandos enteros se convierten antes con inttoreal. div (division entera) y mod solo admiten enteros.

- Cuando se mezclan entero y real (por ejemplo a + r) se usa un solo temporal para la conversion y para el resultado, como teoria: _T1 := inttoreal a ; _T1 := _T1 + r

- La tabla de cuadruplas guarda posiciones de la tabla de simbolos (-1 si un operando no se usa). Las cuadruplas se numeran desde 0.

3. PASOS PARA COMPROBAR EL TRABAJO

Hace falta tener instalados flex, bison, gcc y make.

1) Compilar (desde la carpeta con los ficheros):
    make

   Se genera el ejecutable "compilador". Para borrar los ficheros intermedios: make clean

2) Ejecutar pasando el programa ProAlg como argumento:
    ./compilador programa3.alg

   Se imprime la tabla de simbolos, la tabla de cuadruplas y el codigo de tres direcciones. Si hay algun error, antes de las tablas sale un mensaje "ERROR: ...".

3) Ejemplos incluidos:
    * programa1.alg, programa2.alg, programa3.alg: los ejemplos del enunciado. En programa3.alg se ve el codigo de las expresiones aritmeticas y asignaciones.
    * programa1.alg muestra el aviso "La variable a ya esta declarada" porque a y b aparecen en ent y en sal; las tablas salen bien.
    * pruebaExpresiones.alg: todo lo que traduce el compilador (literales, inttoreal, + - * / div mod, prioridades, menos y mas unario, parentesis).
    * pruebaErrorAsignacion.alg: tipos incompatibles en la asignacion (a := r).
    * pruebaErrorOperador.alg: div con un operando real.
    * pruebaErrorNoDeclarada.alg: uso de una variable no declarada.
