/*
 Guia_0101.v
 902435 - Natan Franca Santa Rita
*/
module Guia_0101;
// define data
 integer a = 27, b=56, c =753, d = 321, e=366 ; // decimal
 reg [7:0] x = 0; // binary (bits - little endian)
// actions
 initial
 begin : main
 $display ( "Guia_0101 - Tests\n" );

 $display ( "a.) 27(10) = X(2)" );
 x = a;
 $display ( "x = %8b\n", x );

 $display ( "b.) 56(10) = X(2)" );
 x = b;
 $display ( "x = %8b\n", x );

 $display ( "c.) 753(10) = X(2)" );
 x = c;
 $display ( "x = %8b\n", x );
 
 $display ( "d.) 321(10) = X(2)" );
 x = d;
 $display ( "x = %8b\n", x );
 
 $display ( "e.) 366(10) = X(2)" );
 x = e;
 $display ( "x = %8b\n", x );
 

 end // main
endmodule // Guia_0101


// Teste e Resultados
// Guia 01 - Ex01b

/*
Guia_0101 - Tests

a.) 27(10) = X(2)
x = 00011011

b.) 56(10) = X(2)
x = 00111000

c.) 753(10) = X(2)
x = 11110001

d.) 321(10) = X(2)
x = 01000001

e.) 366(10) = X(2)
x = 01101110

*/