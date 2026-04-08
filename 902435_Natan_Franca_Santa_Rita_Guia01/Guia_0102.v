/*
 Guia_0102.v
902435 - Natan Franca Santa Rita
*/
module Guia_0102;
// define data
 integer x = 0; // decimal
 reg [7:0] a = 8'b00010010, b= 8'b00010101, c = 8'b00010110, d= 8'b00101011, e= 8'b00111011; // binary (bits - little endian)
// actions
 initial
 begin : main
 $display("Guia_0102 - Tests\n");

 x = a;
 $display("a.) %b(2) = %0d(10)", a, x);

x = b;
$display("b.) %b(2) = %0d(10)", b, x);

x = c;
$display("c.) %b(2) = %0d(10)", c, x);

x = d;
$display("d.) %b(2) = %0d(10)", d, x);

x = e;
$display("e.) %b(2) = %0d(10)", e, x);
 end // main
endmodule // Guia_0102

// Teste e Resultados
// Guia 01 - Ex02b

/*
Guia_0102 - Tests

a.) 00010010(2) = 18(10)
b.) 00010101(2) = 21(10)
c.) 00010110(2) = 22(10)
d.) 00101011(2) = 43(10)
e.) 00111011(2) = 59(10)

*/