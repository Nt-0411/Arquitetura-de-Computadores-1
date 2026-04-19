// -------------------------
// Guia_0806 - ALGEBRAIC ADDER & COMPARATOR
// Nome: Natan França Santa Rita 
// Matricula: 902435
// -------------------------

// -------------------------
// half adder
// -------------------------
module halfAdder (
    output s1,
    output s0,
    input a,
    input b
);
    xor XOR1 (s0, a, b);
    and AND1 (s1, a, b);
endmodule // halfAdder

// -------------------------
// full adder
// -------------------------
module fullAdder (
    output s1,
    output s0,
    input a,
    input b,
    input carryIn
);
    wire carry_or0;
    wire carry_or1;
    wire sumHalf;

    halfAdder HA1 (carry_or0, sumHalf, a, b);
    halfAdder HA2 (carry_or1, s0, carryIn, sumHalf);
    or OR1 (s1, carry_or0, carry_or1);
endmodule // fullAdder

// -------------------------
// Adder Cascata 5bits
// -------------------------
module adder5bits (
    output [4:0] s,     
    output carryOut, 
    input [4:0] a, 
    input [4:0] b,
    input cin
);
    wire [3:0] c;

    fullAdder FA0 (c[0],     s[0], a[0], b[0], cin);
    fullAdder FA1 (c[1],     s[1], a[1], b[1], c[0]);
    fullAdder FA2 (c[2],     s[2], a[2], b[2], c[1]);
    fullAdder FA3 (c[3],     s[3], a[3], b[3], c[2]);
    fullAdder FA4 (carryOut, s[4], a[4], b[4], c[3]);
endmodule // adder5bits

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
// Algebraic Adder & Comparator 5bits
// -------------------------
module algebraicAdder5bits (
    output [4:0] s,
    output cmp_out,
    input [4:0] a,
    input [4:0] b,
    input carryIn, 
    input chave    
);
    wire [4:0] b_xor;
    wire cout;
    wire eq, neq;

    // Inversão condicional 
    xor X0 (b_xor[0], b[0], carryIn);
    xor X1 (b_xor[1], b[1], carryIn);
    xor X2 (b_xor[2], b[2], carryIn);
    xor X3 (b_xor[3], b[3], carryIn);
    xor X4 (b_xor[4], b[4], carryIn);


    adder5bits ADD (s, cout, a, b_xor, carryIn);
    nor NOR_ALL (eq, s[0], s[1], s[2], s[3], s[4]);
    or OR_ALL (neq, s[0], s[1], s[2], s[3], s[4]);
    mux2to1 MUX (cmp_out, eq, neq, chave);

endmodule // algebraicAdder5bits

// -------------------------
// Test Module
// -------------------------
module test_algebraicAdder;
// ------------------------- definir dados
 reg [4:0] x;
 reg [4:0] y; 
 reg op;    // carryIn: 0=Soma, 1=Subtracao
 reg chave; // chave: 0=Igualdade, 1=Desigualdade

 wire [4:0] result;
 wire comp;
 wire [23:0] str_op;
 wire [87:0] str_chave;

 algebraicAdder5bits ALU_0806 (result, comp, x, y, op, chave);

 assign str_op = op ? " - " : " + ";
 assign str_chave = chave ? "Desigual(1)" : "Igual(0)   ";

// ------------------------- parte principal
initial begin
 $display("Guia_0806 - Natan Franca Santa Rita - 902435");
 $display("Test ALU's Algebraic Adder 5b & Comparator");
 $display("   x   op   y   = result ||   Chave     ->  cmp_out"); 

 $monitor("%b %s %b = %b  || %s ->     %b", x, str_op, y, result, str_chave, comp);
        
        
        x = 5'b00000; y = 5'b00000; op = 0; chave = 0; 
        #1 x = 5'b00011; y = 5'b00011; op = 1; chave = 0;
        #1 x = 5'b00011; y = 5'b00011; op = 1; chave = 1; 
        #1 x = 5'b01111; y = 5'b00001; op = 1; chave = 0; 
        #1 x = 5'b01111; y = 5'b00001; op = 1; chave = 1; 
        #1 x = 5'b10000; y = 5'b10000; op = 1; chave = 0; 

        #1 x = 5'b00101; y = 5'b00011; op = 0; chave = 1; 
        #1 x = 5'b00101; y = 5'b01010; op = 1; chave = 0; 
        #1 x = 5'b00101; y = 5'b01010; op = 1; chave = 1; 
        #1 x = 5'b11111; y = 5'b00001; op = 0; chave = 0; 
        #1 x = 5'b10110; y = 5'b10110; op = 1; chave = 1; 

end

endmodule // test_algebraicAdder



//Teste e Resultados 

/*
Guia_0806 - Natan Franca Santa Rita - 902435
Test ALU's Algebraic Adder 5b & Comparator
   x   op    y   = result ||   Chave     ->  cmp_out

00000  +  00000 = 00000  || Igual(0)    ->     1
00011  -  00011 = 00000  || Igual(0)    ->     1
00011  -  00011 = 00000  || Desigual(1) ->     0
01111  -  00001 = 01110  || Igual(0)    ->     0
01111  -  00001 = 01110  || Desigual(1) ->     1
10000  -  10000 = 00000  || Igual(0)    ->     1
*/