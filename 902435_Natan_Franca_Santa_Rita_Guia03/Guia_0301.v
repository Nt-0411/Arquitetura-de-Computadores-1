/*
 Guia_0301.v
 902435 - Natan Franca Santa Rita
*/

module Guia_0301;
// define data
 reg [5:0] a = 8'b0_1010 ; // binary
 reg [7:0] b = 8'b0000_1001 ; // binary
 reg [5:0] c = 8'b101_001 ; // binary
 reg [6:0] d = 8'b0101_011 ; // binary
 reg [7:0] e = 8'b0011_1010 ; // binary

 reg [5:0] a2 = 0; // binary
 reg [7:0] b2 = 0; // binary
 reg [5:0] c2 = 0 ; // binary
 reg [6:0] d2 = 0 ; // binary
 reg [7:0] e2 = 0 ; // binary
// actions
 initial
 begin : main
 $display ( "Guia_0301 - Tests" );
 a2 = ~a + 1;
 $display ( "a = %8b -> C1(a) = %8b -> C2(a) = %8b", a, ~a, a2 );
 b2 = ~b + 1;
 $display ( "b = %8b -> C1(b) = %8b -> C2(b) = %8b", b, ~b, b2 );
 c2 = ~c + 1;
 $display ( "c = %8b -> C1(c) = %8b -> C2(c) = %8b", c, ~c, c2 );
 d2 = ~d + 1;
 $display ( "d = %8b -> C1(d) = %8b -> C2(d) = %8b", d, ~d, d2 );
 e2 = ~e + 1;
 $display ( "e = %8b -> C1(e) = %8b -> C2(e) = %8b", e, ~e, e2 );

 end // main
endmodule // Guia_0301

// Teste e Resultados
// Guia 03 - Ex01b

/*
Guia_0301 - Tests
a =   001010 -> C1(a) =   110101 -> C2(a) =   110110
b = 00001001 -> C1(b) = 11110110 -> C2(b) = 11110111
c =   101001 -> C1(c) =   010110 -> C2(c) =   010111
d =  0101011 -> C1(d) =  1010100 -> C2(d) =  1010101
e = 00111010 -> C1(e) = 11000101 -> C2(e) = 11000110
*/