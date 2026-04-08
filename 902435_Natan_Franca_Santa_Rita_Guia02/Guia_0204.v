/*
 Guia_0204.v
 902435 - Natan Franca Santa Rita
*/

module Guia_0204;
// define data
integer a = 123;
reg [5:0] binA;
reg [11:0] b = 12'h3E4;
reg [8:0] c = 9'o742;
reg [2:0] Id = 3'o3;
reg [11:0] Rd = 12'o1257;
reg [3:0] Ie = 4'hB;
reg [15:0] Re = 16'h4C15;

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
 $display ("Guia_0204 - Tests" );
 binA = Base4toBin(a);
 $display ("a.) 0.123 (4)  = 0.%b (2)", binA );
 $display ("b.) 0.3E4 (16) = 0.%0d%0d%0d%0d%0d%0d (4)", b[11:10], b[9:8], b[7:6], b[5:4], b[3:2], b[1:0] );
 $display ("c.) 0.742 (8) = 0.%b(2)", c);
 $display ("d.) 3,1257 (8) = %0d%0d,%0d%0d%0d%0d%0d%0d (4)", {1'b0, Id[2]}, Id[1:0], // Inteiro
            Rd[11:10], Rd[9:8], Rd[7:6], Rd[5:4], Rd[3:2], Rd[1:0] ); // Fracionario
 $display ( "e) B,4C15(16)= %0d%0d,%0d%0d%0d%0d%0d%0d%0d%0d (4)", 
               Ie[3:2], Ie[1:0], // Inteiro
               Re[15:14], Re[13:12], Re[11:10], Re[9:8], Re[7:6], Re[5:4], Re[3:2], Re[1:0] ); // Fracionario
 
 end // main
endmodule // Guia_0204


// Teste e Resultados
// Guia 02 - Ex04b

/*
Guia_0204 - Tests
a.) 0.123 (4)  = 0.011011 (2)
b.) 0.3E4 (16) = 0.033210 (4)
c.) 0.742 (8) = 0.111100010
d.) 3,1257 (8) = 03,022233 (4)
e) B,4C15(16)= 23,10300111 (4)
*/