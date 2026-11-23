compilador: parser.tab.c lex.yy.o literal.o literal.h nombresDeTipos.h tablaDeSimbolos.o tablaDeSimbolos.h
	gcc parser.tab.c lex.yy.o tablaDeSimbolos.o literal.o
	mv a.exe compilador

parser.tab.c parser.tah.h: parser.y literal.h nombresDeTipos.h tablaDeSimbolos.h
	bison -d -v -t parser.y

lex.yy.o: scanner.l parser.tab.h literal.h nombresDeTipos.h tablaDeSimbolos.h
	flex scanner.l
	gcc -c lex.yy.c

literal.o: literal.c
	gcc -c literal.c

tablaDeSimbolos.o: tablaDeSimbolos.c
	gcc -c tablaDeSimbolos.c

scanner: scannerBeta.l
	flex scannerBeta.l
	gcc lex.yy.c -lfl
	mv a.exe scanner

clean:
	rm *.tab.* lex.yy.c *.o
