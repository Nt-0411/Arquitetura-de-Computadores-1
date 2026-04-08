/*
 Guia_0303.v
 902435 - Natan Franca Santa Rita
*/


module Guia_0303;
// define data
 reg signed [4:0] a = 5'b1_0111; // binary
 reg signed [5:0] b = 6'b11_0101 ; // binary
 reg signed [5:0] c = 6'b10_0100; // binary
 reg signed [6:0] d = 7'b101_1011 ; // binary
 reg signed [6:0] e = 7'b111_1101 ; // binary

 reg signed [7:0] x = 0; 
 reg signed [7:0] y = 0;

// actions
 initial
 begin : main
 $display ( "Guia_0303 - Tests" );

 x = ~a+1;
 y = ~(a-1);
 $display ( "a = %5b -> C1(a) = %5b -> C2(a) -> %5b -> %d -> %0d", a, ~a, x, a, y );
 x = ~b+1;
 y = ~(b-1);
 $display ( "b = %6b -> C1(b) = %6b -> C2(b) -> %6b -> %d -> %0d", b, ~b, x, b, y );
 x = ~c+1;
 y = ~(c-1);
 $display ( "c = %6b -> C1(c) = %6b -> C2(c) -> %6b -> %d -> %0d", c, ~c, x, c, y );
 x = ~d+1;
 y = ~(d-1);
 $display ( "d = %7b -> C1(d) = %7b -> C2(d) -> %7b -> %d -> %0d", d, ~d, x, d, y );
 x = ~e+1;
 y = ~(e-1);
 $display ( "e = %7b -> C1(e) = %7b -> C2(e) -> %7b -> %d -> %0d -> %0h(16)", e, ~e, x, e, y, x );

 end // main end // main
endmodule // Guia_0303


// Teste e Resultados
// Guia 03 - Ex03b

/*
Guia_0303 - Tests
a = 10111 -> C1(a) = 01000 -> C2(a) -> 00001001 ->  -9 -> 9
b = 110101 -> C1(b) = 001010 -> C2(b) -> 00001011 -> -11 -> 11
c = 100100 -> C1(c) = 011011 -> C2(c) -> 00011100 -> -28 -> 28
d = 1011011 -> C1(d) = 0100100 -> C2(d) -> 00100101 -> -37 -> 37
e = 1111101 -> C1(e) = 0000010 -> C2(e) -> 00000011 ->  -3 -> 3 -> 3(16)
*/