// -------------------------
// Guia_0801 - FULL ADDER
// Nome: Natan França Santa Rita 
// Matricula: 902435
// -------------------------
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

module test_fullAdder;
// ------------------------- definir dados
 reg [5:0] x;
 reg [5:0] y; 

 wire [6:0] soma;
 wire carryOut;

 adder6bits ADDER (soma[5:0], carryOut, x, y);

 assign soma[6] = carryOut;
// ------------------------- parte principal
initial begin
 $display("Guia_0801 - Natan Franca Santa Rita - 902435)");
 $display("Test ALU's full adder 6b");
 $display("   x   +    y   =   soma     ||  SomaDecimal"); 
 //como no exemplo o wire soma tem um bit a mais deixei o carry out sendo o primeiro bit da soma(big-endian)

// projetar testes do somador completo
$monitor("%b + %b =  %b   ||  %0d + %0d = %0d", x, y, soma, x, y, soma);
        x = 6'b000000; y = 6'b000000;
        #1 x = 6'b000001; y = 6'b000001;
        #1 x = 6'b000010; y = 6'b000011; 
        #1 x = 6'b011111; y = 6'b000001;
        #1 x = 6'b011111; y = 6'b011111;
        #1 x = 6'b111111; y = 6'b111111;
end
endmodule // test_fullAdder



//Teste e Resultados 

/*Guia_0801 - Natan Franca Santa Rita - 902435)
Test ALU's full adder 6b
   x   +    y   =   soma     ||  SomaDecimal
000000 + 000000 =  0000000   ||  0 + 0 = 0
000001 + 000001 =  0000010   ||  1 + 1 = 2
000010 + 000011 =  0000101   ||  2 + 3 = 5
011111 + 000001 =  0100000   ||  31 + 1 = 32
011111 + 011111 =  0111110   ||  31 + 31 = 62
111111 + 111111 =  1111110   ||  63 + 63 = 126
*/