/*
 Guia_0202.v
 902435 - Natan Franca Santa Rita
*/

module Guia_0202;
// define data
 real x [0:4];
 real Rx; // decimal
 integer y = 7 ; // counter
 integer Ix;
 integer i = 0;
 integer j = 0;
 reg [7:0] Rb [0:4]; // binary Real
 reg [7:0] Ib [0:4]; // binary Inteiro
 reg [7:0] l [0:4]; // letras


// actions
 initial
 begin : main

 x[0] = 0.625;
 x[1] = 1.125;
 x[2] = 2.25;
 x[3] = 4.75;
 x[4] = 5.875;

 l[0] = "a";
 l[1] = "b";
 l[2] = "c";
 l[3] = "d";
 l[4] = "e";

 $display ( "Guia_0202 - Tests" );

 while (i<=4)
 begin
 y = 7;
 j = 0;
 Ix = (x[i] - 0.5);
 Rx = x[i] - Ix;
 Rb[i] = 8'b00000000; 
 Ib[i] = 8'b00000000; 
    while(j<=7)
    begin
    Ib[i][j] = Ix % 2;
    Ix = Ix/2;
    j = j + 1;
    end // end while inteiro

        while ( Rx > 0 && y >= 0 )
        begin
        if ( Rx*2 >= 1 )
        begin
        Rb[i][y] = 1;
        Rx = Rx*2.0 - 1.0;
        end
        else
        begin
        Rb[i][y] = 0;
        Rx = Rx*2.0;
        end // end if
        y=y-1;
        end // end while real

$display("%c.) %f (10) = %8b.%8b (2)", l[i], x[i], Ib[i],  Rb[i]);        
i = i + 1;        
end // while externo
 end // main
endmodule // Guia_0202


// Teste e Resultados
// Guia 02 - Ex02b


/*
Guia_0202 - Tests
a.) 0.625000 (10) = 00000000.10100000 (2)
b.) 1.125000 (10) = 00000001.00100000 (2)
c.) 2.250000 (10) = 00000010.01000000 (2)
d.) 4.750000 (10) = 00000100.11000000 (2)
e.) 5.875000 (10) = 00000101.11100000 (2)
*/