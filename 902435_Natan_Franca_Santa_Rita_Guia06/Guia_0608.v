/*
 Guia_0608.v
 902435 - Natan Franca Santa Rita
*/

// ---------------------
// Original
// ---------------------
module Ex08_Original (output s, input w, x, y, z);
    assign s = (w & x & ~y & z) | (~w & ~x & y & z) | (w & x & y & z) | (~w & ~x & y & ~z);
endmodule

// ---------------------
// -- Simplificado
// ---------------------
module Ex08_Simplificado (output s, input w, x, y, z);
    assign s = (w & x & z) | (~w & ~x & y);
endmodule

// ---------------------
// -- Test Module
// ---------------------
module test_module;
    reg w, x, y, z;
    integer cont;
    wire s_orig, s_simp;

    // Instancias
    Ex08_Original     modOrig (s_orig, w, x, y, z);
    Ex08_Simplificado modSimp (s_simp, w, x, y, z);

    // valores iniciais
    initial begin: start
        w=1'bx; x=1'bx; y=1'bx; z=1'bx; cont=0;
    end

    // parte principal
    initial begin: main
        // identificacao
        $display("Guia_0608 - Natan Franca Santa Rita - 902435");
        $display("Test Expression - Ex 08\n");

        $display("m | w x y z | s_orig  s_simp");
        $monitor("%2d| %b %b %b %b |   %b       %b", cont, w, x, y, z, s_orig, s_simp);
        
        #1 cont=0;  w=0; x=0; y=0; z=0;
        #1 cont=1;  w=0; x=0; y=0; z=1;
        #1 cont=2;  w=0; x=0; y=1; z=0;
        #1 cont=3;  w=0; x=0; y=1; z=1;
        #1 cont=4;  w=0; x=1; y=0; z=0;
        #1 cont=5;  w=0; x=1; y=0; z=1;
        #1 cont=6;  w=0; x=1; y=1; z=0;
        #1 cont=7;  w=0; x=1; y=1; z=1;
        #1 cont=8;  w=1; x=0; y=0; z=0;
        #1 cont=9;  w=1; x=0; y=0; z=1;
        #1 cont=10; w=1; x=0; y=1; z=0;
        #1 cont=11; w=1; x=0; y=1; z=1;
        #1 cont=12; w=1; x=1; y=0; z=0;
        #1 cont=13; w=1; x=1; y=0; z=1;
        #1 cont=14; w=1; x=1; y=1; z=0;
        #1 cont=15; w=1; x=1; y=1; z=1;
        #1 $monitoroff;
    end
endmodule

// TESTE E RESULTADO
// GUIA_0608 - Exercicio 08


/*
Guia_0608 - Natan Franca Santa Rita - 902435
Test Expression - Ex 08

m | w x y z | s_orig  s_simp
 0| x x x x |   x       x
 0| 0 0 0 0 |   0       0
 1| 0 0 0 1 |   0       0
 2| 0 0 1 0 |   1       1
 3| 0 0 1 1 |   1       1
 4| 0 1 0 0 |   0       0
 5| 0 1 0 1 |   0       0
 6| 0 1 1 0 |   0       0
 7| 0 1 1 1 |   0       0
 8| 1 0 0 0 |   0       0
 9| 1 0 0 1 |   0       0
10| 1 0 1 0 |   0       0
11| 1 0 1 1 |   0       0
12| 1 1 0 0 |   0       0
13| 1 1 0 1 |   1       1
14| 1 1 1 0 |   0       0
15| 1 1 1 1 |   1       1
*/