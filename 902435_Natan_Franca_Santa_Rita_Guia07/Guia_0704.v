// -------------------------
// Guia_0704 - GATES
// Nome: Natan Franca Santa Rita
// Matricula: 902435
// -------------------------

// -------------------------
// multiplexer 
// -------------------------
module mux4 (output s, 
             input a, 
             input b, 
             input c, 
             input d, 
             input s2, 
             input s1);
    // definir dados locais
    wire not_s2;
    wire not_s1;
    wire sa, sb, sc, sd;

    // descrever por portas
    not NOT1 (not_s2, s2);
    not NOT2 (not_s1, s1);

    and AND1 (sa, a, not_s2, not_s1);
    and AND2 (sb, b, not_s2, s1);
    and AND3 (sc, c, s2,     not_s1);
    and AND4 (sd, d, s2,     s1);

    or  OR1  (s, sa, sb, sc, sd);
endmodule // mux

// -------------------------
// lu_04
// -------------------------
module lu_04 (output s, 
              input a, 
              input b, 
              input [1:0] select);
    // definir dados locais
    wire w_xor, w_xnor, w_nor, w_or;

    // descrever por portas
    xor  XOR1  (w_xor,  a, b);
    xnor XNOR1 (w_xnor, a, b);
    nor  NOR1  (w_nor,  a, b);
    or   OR1   (w_or,   a, b);

    // selecionar saida (00-XOR, 01-XNOR, 10-NOR, 11-OR)
    mux4 MUX1 (s, w_xor, w_xnor, w_nor, w_or, select[1], select[0]);
endmodule // lu_04

// -------------------------
// test_lu_04
// -------------------------
module test_lu_04;
    // definir dados
    reg x;
    reg y;
    reg [1:0] s;
    wire z;

    // instancia do modulo
    lu_04 LU1 (z, x, y, s);

    // parte principal
    initial
    begin: main
        $display("Guia_0704 - Natan Franca Santa Rita - 902435"); 
        $display("Test LU's module"); 
        $display("   x    y   s2s1    z"); 

        // projetar testes do modulo
        x = 1'b0; y = 1'b0; s = 2'b00;
        #1 $monitor("%4b %4b %5b %4b", x, y, s, z); 
        #1 s = 2'b01;
        #1 s = 2'b10;
        #1 s = 2'b11;

        #1 x = 1'b0; y = 1'b1; s = 2'b00;
        #1 s = 2'b01;
        #1 s = 2'b10;
        #1 s = 2'b11;

        #1 x = 1'b1; y = 1'b0; s = 2'b00;
        #1 s = 2'b01;
        #1 s = 2'b10;
        #1 s = 2'b11;

        #1 x = 1'b1; y = 1'b1; s = 2'b00;
        #1 s = 2'b01;
        #1 s = 2'b10;
        #1 s = 2'b11;

    end // main
endmodule // test_lu_04

//TESTE E RESULTADOS
/*
Guia_0704 - Natan Franca Santa Rita - 902435
Test LU's module
   x    y   s2s1    z
   0    0    00    0
   0    0    01    1
   0    0    10    1
   0    0    11    0
   0    1    00    1
   0    1    01    0
   0    1    10    0
   0    1    11    1
   1    0    00    1
   1    0    01    0
   1    0    10    0
   1    0    11    1
   1    1    00    0
   1    1    01    1
   1    1    10    0
   1    1    11    1
*/