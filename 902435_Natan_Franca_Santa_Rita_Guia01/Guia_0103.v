/*
 Guia_0103.v
902435 - Natan Franca Santa Rita
*/
module Guia_0103;
// define data
 integer a = 49, b=61, c=77, d=135, e=763; // decimal
 integer tempA, i, y;
 reg [10:0] x = 0; // binary
// actions
 initial
 begin : main
 $display ( "Guia_0103 - Tests" );

tempA = a;
i = 0;
y= 0;
while (tempA > 0) begin
    y = y + (tempA % 4) * (10**i);
    tempA = tempA / 4;
    i = i + 1;
  end // Base 4
  
x=y;
 $display ( "a.) %0d (10) = %0d (4)", a, x); 
 
 x=b;
 $display ( "b.) %0d (10) = %o (8) ", b, x);
 
 x=c;
 $display ( "c.) %0d (10) = %X (16)", c, x);
 
 x=d;
 $display ( "d.) %0d (10) =  %X (16)", d, x);
 
 x=e;
 $display ( "e.) %0d (10) =  %x (16)", e, x);

 end // main
endmodule // Guia_0103

// Teste e Resultados
// Guia 01 - Ex03b

/*
Guia_0103 - Tests
a.) 49 (10) = 301 (4)
b.) 61 (10) = 0075 (8)
c.) 77 (10) = 04d (16)
d.) 135 (10) =  087 (16)
e.) 763 (10) =  2fb (16)
*/