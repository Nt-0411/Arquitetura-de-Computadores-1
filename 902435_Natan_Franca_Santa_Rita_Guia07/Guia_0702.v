// -------------------------
// Guia_0702 - GATES
// Nome: Natan Franca Santa Rita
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
// lu_02
// -------------------------
module lu_02 (output s, 
              input a, 
              input b, 
              input select);
    // definir dados locais
    wire w_or;
    wire w_nor;

    // descrever por portas
    or  OR1  (w_or, a, b);
    nor NOR1 (w_nor, a, b);

    // selecionar saida
    mux MUX1 (s, w_or, w_nor, select);
endmodule // lu_02

// -------------------------
// test_lu_02
// -------------------------
module test_lu_02;
    // definir dados
    reg x;
    reg y;
    reg s;
    wire z;

    // instancia do modulo
    lu_02 LU1 (z, x, y, s);

    // parte principal
    initial
    begin: main
        $display("Guia_0702 - Natan Franca Santa Rita - 902435"); 
        $display("Test LU's module\n"); 
        $display("   x    y    s    z"); 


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
endmodule // test_lu_02

//TESTE E RESULTADOS

/*
Guia_0702 - Natan Franca Santa Rita - 902435
Test LU's module

   x    y    s    z
   0    0    0    0
   0    0    1    1
   0    1    0    1
   0    1    1    0
   1    0    0    1
   1    0    1    0
   1    1    0    1
   1    1    1    0
*/