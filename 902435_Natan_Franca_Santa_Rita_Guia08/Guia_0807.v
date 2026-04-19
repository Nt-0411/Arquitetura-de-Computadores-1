// -------------------------
// Guia_0807 - LU COMPARATOR (EQUAL/DIFFERENT)
// Nome: Natan França Santa Rita 
// Matricula: 902435
// -------------------------

// -------------------------
// 1bit equal comparator (Q03)
// -------------------------
module bitEqual (
    output s, 
    input a,
    input b
);
    xnor XNOR1 ( s, a, b );
endmodule 

// -------------------------
// 1bit not equal comparator (Q04)
// -------------------------
module bitDifferent (
    output s, 
    input a,
    input b
);
    xor XOR1 ( s, a, b );
endmodule 

// -------------------------
// Multiplexer 2x1 
// -------------------------
module mux2to1 (
    output s,
    input a, 
    input b,  
    input sel
);
    wire not_sel, w1, w2;

    not N1 (not_sel, sel);
    and A1 (w1, a, not_sel); 
    and A2 (w2, b, sel);     
    or  O1 (s, w1, w2);
endmodule // mux2to1

// -------------------------
// LU Comparator 5bits
// -------------------------
module logicComparator5b (
    output s,
    input [4:0] a,
    input [4:0] b,
    input chave 
);
    wire [4:0] eq;
    wire [4:0] neq;
    wire is_eq, is_neq;

    bitEqual BE0 (eq[0], a[0], b[0]);
    bitEqual BE1 (eq[1], a[1], b[1]);
    bitEqual BE2 (eq[2], a[2], b[2]);
    bitEqual BE3 (eq[3], a[3], b[3]);
    bitEqual BE4 (eq[4], a[4], b[4]);

    bitDifferent BD0 (neq[0], a[0], b[0]);
    bitDifferent BD1 (neq[1], a[1], b[1]);
    bitDifferent BD2 (neq[2], a[2], b[2]);
    bitDifferent BD3 (neq[3], a[3], b[3]);
    bitDifferent BD4 (neq[4], a[4], b[4]);

    and AND_ALL (is_eq, eq[0], eq[1], eq[2], eq[3], eq[4]);

    or  OR_ALL  (is_neq, neq[0], neq[1], neq[2], neq[3], neq[4]);

    mux2to1 MUX (s, is_eq, is_neq, chave);

endmodule // logicComparator5b

// -------------------------
// Test Module
// -------------------------
module test_luComparator;
// ------------------------- definir dados
 reg [4:0] x;
 reg [4:0] y; 
 reg chave; 

 wire result;
 wire [87:0] str_chave;

 logicComparator5b LU_0807 (result, x, y, chave);

 assign str_chave = chave ? "Desigual(1)" : "Igual(0)   ";

// ------------------------- parte principal
initial begin
 $display("Guia_0807 - Natan Franca Santa Rita - 902435");
 $display("Test ALU's LU Comparator 5b");
 $display("   x    e    y   ||   Chave     ->  Resultado"); 

 $monitor("%b e %b  || %s ->     %b", x, y, str_chave, result);
        
        x = 5'b00000; y = 5'b00000; chave = 0; 
        #1 x = 5'b01010; y = 5'b01010; chave = 0; 
        #1 x = 5'b11111; y = 5'b11111; chave = 0; 
        #1 x = 5'b00001; y = 5'b10000; chave = 0; 
        
        #1 x = 5'b00000; y = 5'b00000; chave = 1; 
        #1 x = 5'b01010; y = 5'b01010; chave = 1; 
        #1 x = 5'b11111; y = 5'b11111; chave = 1; 
        #1 x = 5'b00001; y = 5'b10000; chave = 1;

        #1 x = 5'b01100; y = 5'b01101; chave = 0; 
        #1 x = 5'b01100; y = 5'b01101; chave = 1; 
end

endmodule // test_luComparator



//Teste e Resultados 

/*
Guia_0807 - Natan Franca Santa Rita - 902435
Test ALU's LU Comparator 5b
   x    e    y   ||   Chave     ->  Resultado
00000 e 00000  || Igual(0)    ->     1
01010 e 01010  || Igual(0)    ->     1
11111 e 11111  || Igual(0)    ->     1
00001 e 10000  || Igual(0)    ->     0
00000 e 00000  || Desigual(1) ->     0
01010 e 01010  || Desigual(1) ->     0
11111 e 11111  || Desigual(1) ->     0
00001 e 10000  || Desigual(1) ->     1
01100 e 01101  || Igual(0)    ->     0
01100 e 01101  || Desigual(1) ->     1
*/