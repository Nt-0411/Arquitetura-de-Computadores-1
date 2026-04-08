/*
 Guia_0302.v
 902435 - Natan Franca Santa Rita
*/

module Guia_0302;
// define data
 integer a = 213; // quartenario
 reg [5:0] binA = 0; //binary
 reg [7:0] b = 8'hd6 ; // hexa
 integer c = 312; // quartenario
 reg [5:0] binC = 0; //binary
 reg [9:0] d = 10'o157; //octal
 reg [7:0] e = 8'h8e //hexa
;
 reg [5:0] a2 = 0; //binary
 reg [7:0] b2 = 0 ; // binary
 reg [5:0] c2 = 0 ; // binary
 reg [9:0] d2 = 0 ; // binary
 reg [7:0] e2 = 0 ; // binary

 function[7:0] Base4toBin;
    input integer x;
    integer temp;
    reg[7:0] bin;
    integer i;
    integer mult;
    begin
    i = 0;
    mult = 1;
    temp = x;
    bin = 8'b00000000;
    while(temp > 0)
    begin
    i = temp % 10;
    bin = bin + (i*mult);
    temp = temp / 10;
    mult = mult * 4;
    end // end while
    
    Base4toBin = bin;
    end 
endfunction

// actions
 initial
 begin : main
 binA = Base4toBin(a);
 binC = Base4toBin(c);

 $display ( "Guia_0302 - Tests" );
 a2 = ~binA + 1;
 $display ( "a.) %0d(4) => a = %6b -> C1(a) = %6b -> C2(a) = %6b",a, binA, ~binA, a2 );
 b2 = ~b + 1;
 $display ( "b.) %0h(16) => b = %8b -> C1(b) = %8b -> C2(b) = %8b",b, b, ~b, b2 );
 c2 = ~binC + 1;
 $display ( "c.) %0d(4) => c = %6b -> C1(c) = %6b -> C2(c) = %6b",c, binC, ~binC, c2 );
 d2 = ~d + 1;
 $display ( "d.) %0o(8) => d = %10b -> C1(d) = %10b -> C2(d) = %10b",d, d, ~d, d2 );
 e2 = ~e + 1;
 $display ( "e.) %0h(16) => e = %8b -> C1(e) = %8b -> C2(e) = %8b",e, e, ~e, e2 );

 end // main
endmodule // Guia_0302


// Teste e Resultados
// Guia 03 - Ex02b

/*
Guia_0302 - Tests
a.) 213(4) => a = 100111 -> C1(a) = 011000 -> C2(a) = 011001
b.) d6(16) => b = 11010110 -> C1(b) = 00101001 -> C2(b) = 00101010
c.) 312(4) => c = 110110 -> C1(c) = 001001 -> C2(c) = 001010
d.) 157(8) => d = 0001101111 -> C1(d) = 1110010000 -> C2(d) = 1110010001
e.) 8e(16) => e = 10001110 -> C1(e) = 01110001 -> C2(e) = 01110010
*/