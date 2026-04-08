/*
 Guia_0606.v
 902435 - Natan Franca Santa Rita
*/

// ---------------------
// Original
// ---------------------
module Ex06_Original (output s, input x, y, w, z);
    wire w8, w9, w5, w3, w10, w6, w1;
    wire w11, w12, w7, w2;

    assign w8 = ~y;
    assign w9 = ~x;
    assign w5 = w8 | w | w9;
    assign w3 = ~w5;
    assign w10 = y & ~w & x;
    assign w6 = ~w10;
    assign w1 = w3 & w6; 
    assign w11 = y & w & z;
    assign w12 = ~x;
    assign w7 = w11 | w12;
    assign w2 = ~w7;

    assign s = w1 | w2;
endmodule

// ---------------------
// -- Simplificado
// ---------------------
module Ex06_Simplificado (output s, input x, y, w, z);
    assign s = x & (~y | ~w | ~z);
endmodule


// ---------------------
// -- Test Module
// ---------------------
module test_module;
    reg x, y, w, z;
    integer cont;
    wire s_orig, s_simp;

    // Instancias
    Ex06_Original     modOrig (s_orig, x, y, w, z);
    Ex06_Simplificado modSimp (s_simp, x, y, w, z);

    // valores iniciais
    initial begin: start
        x=1'bx; y=1'bx; w=1'bx; z=1'bx; cont=0;
    end

    // parte principal
    initial begin: main
        // identificacao
        $display("Guia_0606 - Natan Franca Santa Rita - 902435");
        $display("Test Circuito Logico - Ex 06\n");

        $display(" M| x y w z | s_orig  s_simp");
        $monitor("%2d| %b %b %b %b |   %b       %b", cont, x, y, w, z, s_orig, s_simp);
        
        #1 cont=0;  x=0; y=0; w=0; z=0;
        #1 cont=1;  x=0; y=0; w=0; z=1;
        #1 cont=2;  x=0; y=0; w=1; z=0;
        #1 cont=3;  x=0; y=0; w=1; z=1;
        #1 cont=4;  x=0; y=1; w=0; z=0;
        #1 cont=5;  x=0; y=1; w=0; z=1;
        #1 cont=6;  x=0; y=1; w=1; z=0;
        #1 cont=7;  x=0; y=1; w=1; z=1;
        #1 cont=8;  x=1; y=0; w=0; z=0;
        #1 cont=9;  x=1; y=0; w=0; z=1;
        #1 cont=10; x=1; y=0; w=1; z=0;
        #1 cont=11; x=1; y=0; w=1; z=1;
        #1 cont=12; x=1; y=1; w=0; z=0;
        #1 cont=13; x=1; y=1; w=0; z=1;
        #1 cont=14; x=1; y=1; w=1; z=0;
        #1 cont=15; x=1; y=1; w=1; z=1;
        #1 $monitoroff;
    end
endmodule

// TESTE E RESULTADO
// GUIA_0606 - Exercicio 06

/*
Guia_0606 - Natan Franca Santa Rita - 902435
Test Circuito Logico - Ex 06

 M| x y w z | s_orig  s_simp
 0| x x x x |   x       x
 0| 0 0 0 0 |   0       0
 1| 0 0 0 1 |   0       0
 2| 0 0 1 0 |   0       0
 3| 0 0 1 1 |   0       0
 4| 0 1 0 0 |   0       0
 5| 0 1 0 1 |   0       0
 6| 0 1 1 0 |   0       0
 7| 0 1 1 1 |   0       0
 8| 1 0 0 0 |   1       1
 9| 1 0 0 1 |   1       1
10| 1 0 1 0 |   1       1
11| 1 0 1 1 |   1       1
12| 1 1 0 0 |   1       1
13| 1 1 0 1 |   1       1
14| 1 1 1 0 |   1       1
15| 1 1 1 1 |   0       0
*/