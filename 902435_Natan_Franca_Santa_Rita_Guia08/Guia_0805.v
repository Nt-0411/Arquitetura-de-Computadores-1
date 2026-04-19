// -------------------------
// Guia_0805 - 2 COMPLEMENT
// Nome: Natan França Santa Rita 
// Matricula: 902435
// -------------------------

// -------------------------
// 1's Complement 6bits
// -------------------------
module onesComplement (
    output [5:0] s,
    input [5:0] a
);
    not NOT0 (s[0], a[0]);
    not NOT1 (s[1], a[1]);
    not NOT2 (s[2], a[2]);
    not NOT3 (s[3], a[3]);
    not NOT4 (s[4], a[4]);
    not NOT5 (s[5], a[5]);
endmodule // onesComplement

// -------------------------
// half adder
// -------------------------
module halfAdder (output s1,
 output s0,
 input a,
 input b);
// descrever por portas
xor XOR1 ( s0, a, b );
and AND1 ( s1, a, b );
endmodule // halfAdder

// -------------------------
// full adder
// -------------------------
module fullAdder ( output s1,
 output s0,
 input a,
 input b,
 input carryIn );
// definir dados locais
  wire carry_or0;
  wire carry_or1;
  wire sumHalf;

// descrever por portas e/ou modulos
    halfAdder HA1 (carry_or0, sumHalf, a, b);
    halfAdder HA2 (carry_or1, s0, carryIn, sumHalf);
    or OR1 (s1, carry_or0, carry_or1);

endmodule // fullAdder

// -------------------------
// Adder Cascata 6bits
// -------------------------
module adder6bits (
    output [5:0] s,     
    output carryOut, 
    input [5:0] a, 
    input [5:0] b
);
wire [4:0] carryIn;

    fullAdder FA0 (carryIn[0],     s[0], a[0], b[0], 1'b0);
    fullAdder FA1 (carryIn[1],     s[1], a[1], b[1], carryIn[0]);
    fullAdder FA2 (carryIn[2],     s[2], a[2], b[2], carryIn[1]);
    fullAdder FA3 (carryIn[3],     s[3], a[3], b[3], carryIn[2]);
    fullAdder FA4 (carryIn[4],     s[4], a[4], b[4], carryIn[3]);
    fullAdder FA5 (carryOut, s[5], a[5], b[5], carryIn[4]);
endmodule // adder6bits

// -------------------------
// 2's Complement 6bits
// -------------------------
module twosComplement (
    output [5:0] s,
    input [5:0] a
);
    wire [5:0] comp1;
    wire cout;
 
    wire [5:0] um = 6'b000001; 

    onesComplement OC1 (comp1, a);
    adder6bits ADD1 (s, cout, comp1, um);

endmodule // twosComplement

// -------------------------
// Test Module
// -------------------------
module test_twosComplement;
// ------------------------- definir dados
 reg signed [5:0] x;

 wire signed[5:0] comp2;

 twosComplement TWOS_COMP (comp2, x);

// ------------------------- parte principal
initial begin
 $display("Guia_0805 - Natan Franca Santa Rita - 902435");
 $display("Test ALU's 2's complement 6b");
 $display("   x   ->   C2(x)   ||  Decimal:  x -> -x"); 

 $monitor("%b ->  %b   ||  %0d -> %0d", x, comp2, x, comp2);
        
        x = 6'b000000; // 0
        #1 x = 6'b000001; // 1
        #1 x = 6'b000011; // 3
        #1 x = 6'b011111; // 31
        #1 x = 6'b100000; // -32 (Caso especial do C2)
        #1 x = 6'b111111; // -1
end
endmodule // test_twosComplement



//Teste e Resultados 

/*
Guia_0805 - Natan Franca Santa Rita - 902435
Test ALU's 2's complement 6b
   x   ->   C2(x)   ||  Decimal:  x -> -x
000000 ->  000000   ||  0 -> 0
000001 ->  111111   ||  1 -> -1
000011 ->  111101   ||  3 -> -3
011111 ->  100001   ||  31 -> -31
100000 ->  100000   ||  -32 -> -32
111111 ->  000001   ||  -1 -> 1
*/