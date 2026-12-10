algoritmo expresiones;
    ent x: entero;
{Prec: cierto}
    var
        a, b, c: entero;
        r, s: real;
    fvar;
    a := 2;
    b := 2;
    r := 2.0;
    s := a;
    a := a - b - c;
    a := a + b * c;
    s := a + r;
    r := r - a;
    s := a / b;
    a := a div b;
    a := a mod 2;
    a := -b * (a + c);
    s := -r;
    a := +b
{Post: cierto}
falgoritmo.
