/*
 Guia_0607.v
 902435 - Natan Franca Santa Rita
*/

// ---------------------
// Original
// ---------------------
module Ex07_Original (output s, input x, y, z);
    assign s = (x | ~y | ~z) & (x | ~y | z) & (~x | y | ~z);
endmodule

// ---------------------
// -- Simplificado
// ---------------------
module Ex07_Simplificado (output s, input x, y, z);
    assign s = (x | ~y) & (~x | y | ~z);
endmodule

// ---------------------
// -- Test Module
// ---------------------
module test_module;
    reg x, y, z;
    integer cont;
    wire s_orig, s_simp;

    // Instancias
    Ex07_Original     modOrig (s_orig, x, y, z);
    Ex07_Simplificado modSimp (s_simp, x, y, z);

    // valores iniciais
    initial begin: start
        x=1'bx; y=1'bx; z=1'bx; cont=0;
    end

    // parte principal
    initial begin: main
        // identificacao
        $display("Guia_0607 - Natan Franca Santa Rita - 902435");
        $display("Test Expression - Ex 07\n");

        $display("m|  x y z | s_orig  s_simp");
        $monitor("%0d|  %b %b %b |   %b       %b", cont, x, y, z, s_orig, s_simp);
        
        #1 cont=0; x=0; y=0; z=0;
        #1 cont=1; x=0; y=0; z=1;
        #1 cont=2; x=0; y=1; z=0;
        #1 cont=3; x=0; y=1; z=1;
        #1 cont=4; x=1; y=0; z=0;
        #1 cont=5; x=1; y=0; z=1;
        #1 cont=6; x=1; y=1; z=0;
        #1 cont=7; x=1; y=1; z=1;
        #1 $monitoroff;
    end
endmodule

// TESTE E RESULTADO
// GUIA_0607 - Exercicio 07

/*
Guia_0607 - Natan Franca Santa Rita - 902435
Test Expression - Ex 07

m|  x y z | s_orig  s_simp
0|  x x x |   x       x
0|  0 0 0 |   1       1
1|  0 0 1 |   1       1
2|  0 1 0 |   0       0
3|  0 1 1 |   0       0
4|  1 0 0 |   1       1
5|  1 0 1 |   0       0
6|  1 1 0 |   1       1
7|  1 1 1 |   1       1
*/