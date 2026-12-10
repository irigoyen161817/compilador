 //  1: ZONA DE DECLARACIONES
 // PARTE 1.2: Cosas que necesitamos que esten en el .c
%{
	#include <stdio.h>
	#include <stdlib.h>
	#include "nombresDeTipos.h"
	#include "literal.h"
	#include "tablaDeSimbolos.h"
	#include "tablaDeCuadruplas.h"
	#include "listaCadenas.h"
	#include "expresion.h"
	ExpresionT generaOperacion(ExpresionT e1, ExpresionT e2, NombreDeOperadorT opEnt, NombreDeOperadorT opReal);
	int yylex(); // Usamos la funcion que se crea gracias a flex
	void yyerror(char *); // Prototipo de una funcion necesaria
	extern FILE* yyin; // Usamos la varible de Flex en la que viene la entrada
	TablaDeSimbolos ts; //Es donde guardaremos los simbolos
	TablaDeCuadruplas tc; //Es donde guardaremos las cuadruplas
	#define YYDEBUG 1 //Permite activar el modo Debugg de Bison
%}

 //PARTE 2.2: Declaracion de los tokens del lenguaje y declaracion de los tipos del
 // union en los que flex nos enviara el valor asociado a los tokens multivaluados

%token constTK
%token <literal> literalTK
%token fconstTK
%token igualTK

 // Palabras reservadas
%token accionTK
%token algoritmoTK
%token booleanoTK
%token cadenaTK
%token caracterTK
%token continuarTK
%token deTK
%token devTK
%token divTK
%token entTK
%token enteroTK
%token entradaSalidaTK
%token faccionTK
%token falgoritmoTK
%token ffuncionTK
%token fmientrasTK
%token fparaTK
%token fsiTK
%token ftipoTK
%token ftuplaTK
%token funcionTK
%token fvarTK
%token hacerTK
%token hastaTK
%token mientrasTK
%token modTK
%token noTK
%token oTK
%token paraTK
%token realTK
%token refTK
%token salTK
%token siTK
%token tablaTK
%token tipoTK
%token tuplaTK
%token varTK
%token yTK

 // Identificadores (llevan su nombre)
%token <cadena> identificadorTK

 // Comentarios { ... }
%token comentarioTK

 // Simbolos y operadores
%token asignacionTK
%token composicionSecuencialTK
%token separadorTK
%token subrangoTK
%token tipoVariableTK
%token entoncesTK
%token siNoSiTK
%token inicioArrayTK
%token finArrayTK
%token puntoTK
%token parentesisAbiertoTK
%token parentesisCerradoTK
%token masTK
%token menosTK
%token porTK
%token divisionTK
%token menorTK
%token mayorTK
%token menorIgualTK
%token mayorIgualTK
%token distintoTK

%token <entero>   literalEnteroTK
%token <real>     literalRealTK
%token <caracter> literalCaracterTK
%token <cadena>   literalCadenaTK
%token <booleano> literalBooleanoTK
%token <cadena> identificadorBooleanoTK
 //PARTE 2.3: Definiciones de prioridades

%left oTK
%left yTK
%right noTK //Hago noTK muy prioritario y asociativo a derecha
%left masTK menosTK //+ y - misma prioridad, asociativos a izquierdas
%left porTK divisionTK divTK modTK //* / div mod mas prioritarios que + y -
%right menosUnarioTK //token ficticio para el menos y mas unario

 //PARTE 2.3: Creamos el union necesario para valores de flex y traducciones de bison

%union{
	char* cadena;
	int entero;
	float real;
	char caracter;
	ValorBooleanoT booleano;
	LiteralT literal;
	ListaCadenas palid;
	ExpresionT expresion; //place y tipo de una expresion (Tema 7, pag. 201)
}

 //PARTE 2.4: Asignacion de traducciones a las variables

//%type <entero> listaDeclConstantesV  //para contar las que se definen
%type <entero> d_tipoV
%type <palid> lista_idV
%type <entero> tipo_baseV
%type <cadena> nombre_varV
%type <expresion> expresionV exp_aV operandoV
%%

 //zona producciones

 //4.1 (axioma: es la primera produccion)


desc_algoritmoV: algoritmoTK identificadorTK composicionSecuencialTK cabecera_algV bloque_algV falgoritmoTK puntoTK {}
	;
cabecera_algV: decl_globalesV decl_a_fV decl_ent_salV comentarioTK {}
	;
bloque_algV: bloqueV comentarioTK {}
	;
decl_globalesV: declaracion_tipoV decl_globalesV {}
	| declaracion_cteV decl_globalesV {}
	| /* vacio */ {}
	;
decl_a_fV: accion_dV decl_a_fV {}
	| funcion_dV decl_a_fV {}
	| /* vacio */ {}
	;
bloqueV: declaracionesV instruccionesV {}
	;
declaracionesV: declaracion_tipoV declaracionesV {}
	| declaracion_cteV declaracionesV {}
	| declaracion_varV declaracionesV {}
	| /* vacio */ {}
	;

 //4.1.1
declaracion_tipoV: tipoTK lista_d_tipoV ftipoTK composicionSecuencialTK {}
	;
declaracion_cteV: constTK lista_d_cteV fconstTK composicionSecuencialTK {}
	;
declaracion_varV: varTK lista_d_varV fvarTK composicionSecuencialTK {}
	;

 //4.1.2
lista_d_tipoV: identificadorTK igualTK d_tipoV composicionSecuencialTK lista_d_tipoV {}
	| /* vacio */ {}
	;
tipo_baseV: enteroTK { $$ = ENTERO; }
	| realTK { $$ = REAL; }
	| booleanoTK { $$ = BOOLEANO; }
	| caracterTK { $$ = CARACTER; }
	| cadenaTK { $$ = CADENA; }
	;
d_tipoV: tuplaTK lista_camposV ftuplaTK {}
	| tablaTK inicioArrayTK expresion_tV subrangoTK expresion_tV finArrayTK deTK d_tipoV {}
	| identificadorTK {}
	| expresion_tV subrangoTK expresion_tV {}
	| refTK d_tipoV {}
	| tipo_baseV {
		$$ = $1;
	}
	;
expresion_tV: expresionV {}
	| literalTK {}
	;

literalV: literalEnteroTK   {}
        | literalRealTK     {}
        | literalCaracterTK {}
        | literalCadenaTK   {}
        | literalBooleanoTK {}
        ;
 //4.1.3
lista_d_cteV: nombre_varV igualTK literalV composicionSecuencialTK lista_d_cteV {}
	| /* vacio */ {}
	;
lista_d_varV: lista_idV tipoVariableTK d_tipoV composicionSecuencialTK lista_d_varV {
		//en $3 estara el tipo
		//en $1 estaran los identificadores
		ListaCadenas l;
		for (l = $1; l != NULL; l = l->sig)
			insertaSimbolo(&ts, l->nombre, $3);
	}
	| /* vacio */ {}
	;
lista_idV: nombre_varV separadorTK lista_idV {
		$$ = nuevoNodoCadena($1, $3);
	}
	| nombre_varV {
		$$ = nuevoNodoCadena($1, NULL);
	}
	;
nombre_varV: identificadorTK { $$ = $1; }
	| identificadorBooleanoTK { $$ = $1; }
	;
lista_camposV: nombre_varV tipoVariableTK d_tipoV composicionSecuencialTK lista_camposV {}
	| /* vacio */ {}
	;
decl_ent_salV: decl_entV {}
	| decl_entV decl_salV {}
	| decl_salV {}
	;
decl_entV: entTK lista_d_varV {}
	;
decl_salV: salTK lista_d_varV {}
	;
 //4.1.4
 expresionV: exp_aV { $$ = $1; }
	| exp_bV {}
	| funcion_llV {}
	;

exp_aV: exp_aV masTK exp_aV
	{
		$$ = generaOperacion($1, $3, SUMA_ENT, SUMA_REAL);
		if ($$.place == -1) YYABORT;
	}
	| exp_aV menosTK exp_aV
	{
		$$ = generaOperacion($1, $3, RESTA_ENT, RESTA_REAL);
		if ($$.place == -1) YYABORT;
	}
	| exp_aV porTK exp_aV
	{
		$$ = generaOperacion($1, $3, MULT_ENT, MULT_REAL);
		if ($$.place == -1) YYABORT;
	}
	| exp_aV divisionTK exp_aV
	{
		//Si los dos son enteros, se pasa E1 a real y generaOperacion convierte E2
		ExpresionT e1 = $1;
		if ($1.tipo == ENTERO && $3.tipo == ENTERO) {
			e1.tipo = REAL;
			e1.place = nuevoTemporal(&ts, REAL);
			gen(&tc, INTTOREAL, $1.place, -1, e1.place);
		}
		$$ = generaOperacion(e1, $3, DIV_REAL, DIV_REAL);
		if ($$.place == -1) YYABORT;
	}
	| exp_aV modTK exp_aV
	{
		//mod solo admite enteros
		if ($1.tipo != ENTERO || $3.tipo != ENTERO) {
			printf("ERROR: mod solo admite operandos enteros\n");
			YYABORT;
		}
		$$ = generaOperacion($1, $3, MOD, MOD);
	}
	| exp_aV divTK exp_aV
	{
		//div solo admite enteros
		if ($1.tipo != ENTERO || $3.tipo != ENTERO) {
			printf("ERROR: div solo admite operandos enteros\n");
			YYABORT;
		}
		$$ = generaOperacion($1, $3, DIV_ENT, DIV_ENT);
	}
	| parentesisAbiertoTK exp_aV parentesisCerradoTK
	{
		$$ = $2;
	}
	| operandoV { $$ = $1; }
	| literalEnteroTK
	{
		char * nombre = malloc(32);
		sprintf(nombre, "%d", $1);
		
		int posicion = buscaSimbolo(&ts, nombre);
		if (posicion == -1)
			posicion = insertaSimbolo(&ts, nombre, ENTERO);
		$$.place = posicion;
		$$.tipo = ENTERO;
	}
	| literalRealTK
	{
		char * nombre = malloc(32);
		sprintf(nombre, "%f", $1);
		int posicion = buscaSimbolo(&ts, nombre);
		if (posicion == -1)
			posicion = insertaSimbolo(&ts, nombre, REAL);
		$$.place = posicion;
		$$.tipo = REAL;
	}
	| menosTK exp_aV %prec menosUnarioTK
	{
		if ($2.tipo == ENTERO) {
			$$.tipo = ENTERO;
			$$.place = nuevoTemporal(&ts, ENTERO);
			gen(&tc, MENOS_UNARIO_ENT, $2.place, -1, $$.place);
		}
		else if ($2.tipo == REAL) {
			$$.tipo = REAL;
			$$.place = nuevoTemporal(&ts, REAL);
			gen(&tc, MENOS_UNARIO_REAL, $2.place, -1, $$.place);
		}
		else {
			printf("ERROR: el menos unario solo admite operandos numericos\n");
			YYABORT;
		}
	}
	| masTK exp_aV %prec menosUnarioTK
	{
		if ($2.tipo != ENTERO && $2.tipo != REAL) {
			printf("ERROR: el mas unario solo admite operandos numericos\n");
			YYABORT;
		}
		$$ = $2;
	}
	;
exp_bV: exp_bV yTK exp_bV {}
	| exp_bV oTK exp_bV {}
	| noTK exp_bV {}
	| operando_booleanoV {}
	| literalBooleanoTK {}
	| expresionV oprelV expresionV {}
	| parentesisAbiertoTK exp_bV parentesisCerradoTK {}
	;
oprelV: menorTK {}
	| mayorTK {}
	| igualTK {}
	| distintoTK {}
	| mayorIgualTK {}
	| menorIgualTK {}
	;
operandoV: identificadorTK
	{
		int posicion = buscaSimbolo(&ts, $1);
		if (posicion == -1) {
			printf("ERROR: la variable %s no esta declarada\n", $1);
			YYABORT;
		}
		$$.place = posicion;
		$$.tipo = consultaTipo(&ts, posicion);
	}
	| operandoV puntoTK operandoV {}
	| operandoV inicioArrayTK expresionV finArrayTK {}
	| operandoV refTK {}
	;

operando_booleanoV: identificadorBooleanoTK {}
	;

 //4.1.5
instruccionesV: instruccionV composicionSecuencialTK instruccionesV {}
	| instruccionV {}
	;
instruccionV: continuarTK {}
	| asignacionV {}
	| alternativaV {}
	| iteracionV {}
	| accion_llV {}
	;
asignacionV: operandoV asignacionTK expresionV
	{
		//mismo tipo
		if ($1.tipo == $3.tipo)
			gen(&tc, COPIA, $3.place, -1, $1.place);
		//igualar entero a real
		else if ($1.tipo == REAL && $3.tipo == ENTERO)
			gen(&tc, INTTOREAL, $3.place, -1, $1.place);
		//tipos incompatibles
		else {
			printf("ERROR: tipos incompatibles en la asignacion\n");
			YYABORT;
		}
	}
	| operando_booleanoV asignacionTK expresionV {}
	;
alternativaV: siTK expresionV entoncesTK instruccionesV lista_opcionesV fsiTK {}
	;
lista_opcionesV: siNoSiTK expresionV entoncesTK instruccionesV lista_opcionesV {}
	| /* vacio */ {}
	;
iteracionV: it_cota_fijaV {}
	| it_cota_expV {}
	;
it_cota_expV: mientrasTK expresionV hacerTK instruccionesV fmientrasTK {}
	;
it_cota_fijaV: paraTK identificadorTK asignacionTK expresionV hastaTK expresionV hacerTK instruccionesV fparaTK {}
	;

 //4.1.6
accion_dV: accionTK a_cabeceraV bloqueV faccionTK {}
	;
funcion_dV: funcionTK f_cabeceraV bloqueV devTK expresionV ffuncionTK {}
	;
a_cabeceraV: identificadorTK parentesisAbiertoTK d_par_formV parentesisCerradoTK composicionSecuencialTK {}
	;
f_cabeceraV: identificadorTK parentesisAbiertoTK lista_d_varV parentesisCerradoTK devTK d_tipoV composicionSecuencialTK {}
	;
d_par_formV: d_p_formV composicionSecuencialTK d_par_formV {}
	| /* vacio */ {}
	;
d_p_formV: entTK lista_idV tipoVariableTK d_tipoV {}
	| salTK lista_idV tipoVariableTK d_tipoV {}
	| entradaSalidaTK lista_idV tipoVariableTK d_tipoV {}
	;
accion_llV: identificadorTK parentesisAbiertoTK l_llV parentesisCerradoTK {}
	;
funcion_llV: identificadorTK parentesisAbiertoTK l_llV parentesisCerradoTK {}
	;
l_llV: expresionV separadorTK l_llV {}
	| expresionV {}
	;
%%
int main(int argc, char **argv){
	++argv, --argc;

	if (argc > 0)
		yyin = fopen(argv[0], "r");
	else
		yyin = stdin;
	ts = nuevaTablaDeSimbolos();
	tc = nuevaTablaDeCuadruplas();
	yyparse();
	imprimeTablaDeSimbolos(ts);
	imprimeTablaDeCuadruplas(tc);
	imprimeCodigoTresDirecciones(tc, ts);
}


void yyerror(char * s){
	printf("\tBISON: ERROR, %s\n", s);
}

//E -> E1 op E2 con tipos
//Se usa un solo temporal T, si hay error devuelve place = -1.
ExpresionT generaOperacion(ExpresionT e1, ExpresionT e2, NombreDeOperadorT opEnt, NombreDeOperadorT opReal){
	ExpresionT e;

	if ((e1.tipo != ENTERO && e1.tipo != REAL) || (e2.tipo != ENTERO && e2.tipo != REAL)) {
		printf("ERROR: operandos no numericos en una expresion aritmetica\n");
		e.place = -1;
		return e;
	}

	//entero op entero
	if (e1.tipo == ENTERO && e2.tipo == ENTERO) {
		e.tipo = ENTERO;
		e.place = nuevoTemporal(&ts, ENTERO);
		gen(&tc, opEnt, e1.place, e2.place, e.place);
	}
	//entero op real
	else if (e1.tipo == ENTERO) {
		e.tipo = REAL;
		e.place = nuevoTemporal(&ts, REAL);
		gen(&tc, INTTOREAL, e1.place, -1, e.place);
		gen(&tc, opReal, e.place, e2.place, e.place);
	}
	//real op entero
	else if (e2.tipo == ENTERO) {
		e.tipo = REAL;
		e.place = nuevoTemporal(&ts, REAL);
		gen(&tc, INTTOREAL, e2.place, -1, e.place);
		gen(&tc, opReal, e1.place, e.place, e.place);
	}
	//real op real
	else {
		e.tipo = REAL;
		e.place = nuevoTemporal(&ts, REAL);
		gen(&tc, opReal, e1.place, e2.place, e.place);
	}
	return e;
}
