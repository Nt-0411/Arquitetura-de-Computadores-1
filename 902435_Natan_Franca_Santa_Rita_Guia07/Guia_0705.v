// -------------------------
// Guia_0705 - GATES
// Nome: Natan Franca Santa Rita
// Matricula: 902435
// -------------------------

// -------------------------
// multiplexer
// -------------------------
module mux8 (output s, 
             input i0, input i1, input i2, input i3, 
             input i4, input i5, input i6, input i7, 
             input s2, input s1, input s0);
    // definir dados locais
    wire not_s2, not_s1, not_s0;
    wire w0, w1, w2, w3, w4, w5, w6, w7;

    // descrever por portas
    not NOT_S2 (not_s2, s2);
    not NOT_S1 (not_s1, s1);
    not NOT_S0 (not_s0, s0);

    // Cada AND de 4 entradas habilita uma das 8 opcoes
    and AND0 (w0, i0, not_s2, not_s1, not_s0); 
    and AND1 (w1, i1, not_s2, not_s1, s0);     
    and AND2 (w2, i2, not_s2, s1,     not_s0); 
    and AND3 (w3, i3, not_s2, s1,     s0);     
    and AND4 (w4, i4, s2,     not_s1, not_s0); 
    and AND5 (w5, i5, s2,     not_s1, s0);     
    and AND6 (w6, i6, s2,     s1,     not_s0); 
    and AND7 (w7, i7, s2,     s1,     s0);     

    // Porta OR de 8 entradas para juntar tudo
    or  OR_FINAL (s, w0, w1, w2, w3, w4, w5, w6, w7);
endmodule // mux8

// -------------------------
// lu_05
// -------------------------
module lu_05 (output s, 
              input a, 
              input b, 
              input [2:0] select);
    // definir dados locais
    wire w_not_a, w_and, w_nand, w_or, w_nor, w_xor, w_xnor, w_not_b;

    // descrever as 8 operacoes por portas nativas
    not  NOT1  (w_not_a, a);
    and  AND1  (w_and,   a, b);
    nand NAND1 (w_nand,  a, b);
    or   OR1   (w_or,    a, b);
    nor  NOR1  (w_nor,   a, b);
    xor  XOR1  (w_xor,   a, b);
    xnor XNOR1 (w_xnor,  a, b);
    not  NOT2  (w_not_b, b); 

    // selecionar saida com o MUX 8x1
    mux8 MUX1 (s, w_not_a, w_and, w_nand, w_or, w_nor, w_xor, w_xnor, w_not_b, 
               select[2], select[1], select[0]);
endmodule // lu_05

// -------------------------
// test_lu_05
// -------------------------
module test_lu_05;
    // definir dados
    reg x;
    reg y;
    reg [2:0] s;
    wire z;
    integer i; 

    // instancia do modulo
    lu_05 LU1 (z, x, y, s);

    // parte principal
    initial
    begin: main
        $display("Guia_0705 - Natan Franca Santa Rita - 902435"); 
        $display("Test LU's module "); 
        $display("   x    y   s2s1s0  z"); 

       x = 1'b0; y = 1'b0; s = 3'b000;
        #1 $monitor("%4b %4b     %3b   %1b", x, y, s, z); 

        #1 s = 3'b001;
        #1 s = 3'b010;
        #1 s = 3'b011;
        #1 s = 3'b100;
        #1 s = 3'b101;
        #1 s = 3'b110;
        #1 s = 3'b111;

        #1 x = 1'b0; y = 1'b1; s = 3'b000;
        #1 s = 3'b001;
        #1 s = 3'b010;
        #1 s = 3'b011;
        #1 s = 3'b100;
        #1 s = 3'b101;
        #1 s = 3'b110;
        #1 s = 3'b111;

        #1 x = 1'b1; y = 1'b0; s = 3'b000;
        #1 s = 3'b001;
        #1 s = 3'b010;
        #1 s = 3'b011;
        #1 s = 3'b100;
        #1 s = 3'b101;
        #1 s = 3'b110;
        #1 s = 3'b111;

        #1 x = 1'b1; y = 1'b1; s = 3'b000;
        #1 s = 3'b001;
        #1 s = 3'b010;
        #1 s = 3'b011;
        #1 s = 3'b100;
        #1 s = 3'b101;
        #1 s = 3'b110;
        #1 s = 3'b111;

    end // main
endmodule // test_lu_05


//TESTE E RESULTADOS

/*
Guia_0705 - Natan Franca Santa Rita - 902435
Test LU's module 
   x    y   s2s1s0  z
   0    0     000   1
   0    0     001   0
   0    0     010   1
   0    0     011   0
   0    0     100   1
   0    0     101   0
   0    0     110   1
   0    0     111   1
   0    1     000   1
   0    1     001   0
   0    1     010   1
   0    1     011   1
   0    1     100   0
   0    1     101   1
   0    1     110   0
   0    1     111   0
   1    0     000   0
   1    0     001   0
   1    0     010   1
   1    0     011   1
   1    0     100   0
   1    0     101   1
   1    0     110   0
   1    0     111   1
   1    1     000   0
   1    1     001   1
   1    1     010   0
   1    1     011   1
   1    1     100   0
   1    1     101   0
   1    1     110   1
   1    1     111   0
*/