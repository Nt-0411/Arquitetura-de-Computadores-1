/*
 Guia_0605.v
 902435 - Natan Franca Santa Rita
*/

// ---------------------
// Original
// ---------------------
module Ex05_Original (output s, input x, y, z);
    wire w8, w9, w5, w3, w6, w4, w1;
    wire w10, w11, w7, w2;

    assign w8 = ~y;
    assign w9 = ~x;
    assign w5 = w8 | w9;
    assign w3 = ~w5;
    assign w6 = x & y;
    assign w4 = ~w6;
    assign w1 = w3 & w4; 
    assign w10 = y & z;
    assign w11 = ~x;
    assign w7 = w10 | w11;
    assign w2 = ~w7;

    assign s = w1 | w2;
endmodule

// ---------------------
// -- Simplificado
// ---------------------
module Ex05_Simplificado (output s, input x, y, z);
    assign s = (x & ~y) | (x & ~z);
endmodule


// ---------------------
// -- Test Module
// ---------------------
module test_module;
    reg x, y, z;
    integer cont;
    wire s_orig, s_simp;

    // Instancias
    Ex05_Original     modOrig (s_orig, x, y, z);
    Ex05_Simplificado modSimp (s_simp, x, y, z);

    // valores iniciais
    initial begin: start
        x=1'bx; y=1'bx; z=1'bx; cont=0;
    end

    // parte principal
    initial begin: main
        // identificacao
        $display("Guia_0605 - Natan Franca Santa Rita - 902435");
        $display("Test Circuito Logico - Ex 05\n");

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
// GUIA_0604 - Exercicio 05

/*
Guia_0605 - Natan Franca Santa Rita - 902435
Test Circuito Logico - Ex 05

m|  x y z | s_orig  s_simp
0|  x x x |   x       x
0|  0 0 0 |   0       0
1|  0 0 1 |   0       0
2|  0 1 0 |   0       0
3|  0 1 1 |   0       0
4|  1 0 0 |   1       1
5|  1 0 1 |   1       1
6|  1 1 0 |   1       1
7|  1 1 1 |   0       0
*/