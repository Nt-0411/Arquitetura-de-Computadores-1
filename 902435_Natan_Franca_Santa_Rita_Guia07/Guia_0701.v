// -------------------------
// Guia_0701 - GATES
// Nome: Natan França Santa Rita
// Matricula: 902435
// -------------------------

// -------------------------
// multiplexer
// -------------------------
module mux (output s, 
            input a, 
            input b, 
            input select);
    // definir dados locais
    wire not_select;
    wire sa;
    wire sb;

    // descrever por portas
    not NOT1 (not_select, select);
    and AND1 (sa, a, not_select);
    and AND2 (sb, b, select);
    or  OR1  (s, sa, sb);
endmodule // mux

// -------------------------
// lu_01
// -------------------------
module lu_01 (output s, 
              input a, 
              input b, 
              input select);
    // definir dados locais
    wire w_and;
    wire w_nand;

    // descrever por portas
    and  AND1  (w_and, a, b);
    nand NAND1 (w_nand, a, b);

    // selecionar saida
    mux MUX1 (s, w_and, w_nand, select);
endmodule // lu_01

// -------------------------
// test_lu_01
// -------------------------
module test_lu_01;
    // definir dados
    reg x;
    reg y;
    reg s;
    wire z;

    // instancia do modulo
    lu_01 LU1 (z, x, y, s);

    // parte principal
    initial
    begin: main
        $display("Guia_0701 - Natan Franca Santa Rita - 902435"); 
        $display("Test LU's module\n"); 
        $display("   x    y    s    z"); 

        // projetar testes do modulo
        x = 1'b0; y = 1'b0; s = 1'b0;
        #1 $monitor("%4b %4b %4b %4b", x, y, s, z);
        #1 s = 1'b1; 
        #1 x = 1'b0; y = 1'b1; s = 1'b0;
        #1 s = 1'b1;
        #1 x = 1'b1; y = 1'b0; s = 1'b0;
        #1 s = 1'b1;
        #1 x = 1'b1; y = 1'b1; s = 1'b0;
        #1 s = 1'b1;
    end // main
endmodule // test_lu_01



//TESTE E RESULTADOS

/*
Guia_0701 - Natan Franca Santa Rita - 902435
Test LU's module

   x    y    s    z
   0    0    0    0
   0    1    0    0
   1    0    0    0
   1    1    0    1
   0    0    1    1
   0    1    1    1
   1    0    1    1
   1    1    1    0
*/