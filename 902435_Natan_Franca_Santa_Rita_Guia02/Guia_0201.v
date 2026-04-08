/*
 Guia_0201.v
 902435 - Natan Franca Santa Rita
*/
module Guia_0201;
// define data
 real x = 0 ; // decimal
 real power2 = 1.0; // power of 2
 integer y = 7 ; // counter
 integer i = 0;
 reg [7:0] b [0:4]; // binary vector (only fraction part, Big Endian)
 reg [1:0] bi [0:4];
 reg [7:0] l [0:4]; // letras
// actions
 initial
 begin : main

 b[0] = 8'b00011000; 
 b[1] = 8'b01101000; 
 b[2] = 8'b10001000; 
 b[3] = 8'b01011000; 
 b[4] = 8'b10101000; 

 bi[0] = 2'b00;
 bi[1] = 2'b00;
 bi[2] = 2'b00;
 bi[3] = 2'b01;
 bi[4] = 2'b10;

 l[0] = "a";
 l[1] = "b";
 l[2] = "c";
 l[3] = "d";
 l[4] = "e";

 $display ( "Guia_0201 - Tests" );
 while(i<=4)
 begin
    x=bi[i];
    y=7;
    power2 = 1.0;
        while ( y >= 0 )
        begin
        power2 = power2 / 2.0;
        if ( b[i][y] == 1 )
        begin
        x = x + power2;
        end
         y=y-1;
        end // end while
    $display ( "%c.) %b.%8b (2) =  %f(10)", l[i], bi[i], b[i], x);    
    i = i + 1;
 end // end while externo       
 end // main
endmodule // Guia_0201

// Teste e Resultados
// Guia 02 - Ex01b

/*
Guia_0201 - Tests
a.) 00.00011000 (2) =  0.093750(10)
b.) 00.01101000 (2) =  0.406250(10)
c.) 00.10001000 (2) =  0.531250(10)
d.) 01.01011000 (2) =  1.343750(10)
e.) 10.10101000 (2) =  2.656250(10)
*/
