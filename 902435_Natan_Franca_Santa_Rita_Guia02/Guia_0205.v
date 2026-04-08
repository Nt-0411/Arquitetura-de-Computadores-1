/*
 Guia_0205.v
 902435 - Natan Franca Santa Rita
*/

module Guia_0205;
// define data
 reg [7:0] a1 = 8'b00100011 ; // binary
 reg [7:0] a2 = 8'b00010010 ; // binary
 reg [7:0] b1 = 8'b01010010 ; // binary
 reg [7:0] b2 = 8'b00011011 ; // binary
 reg [7:0] c1 = 8'b00101101 ; // binary
 reg [7:0] c2 = 8'b00010101 ; // binary
 reg [7:0] d1 = 8'b01010101 ; // binary
 reg [7:0] d2 = 8'b00001111 ; // binary
 reg [7:0] e1 = 8'b01101101 ; // binary
 reg [7:0] e2 = 8'b00001101 ; // binary

 reg [15:0] temp =8'b0; // binary temporario

// actions
 initial
 begin : main
 $display ( "Guia_0205 - Tests" );
 temp = a1 + a2;
 $display ("a.) %0b,%b + %0b,%b = %0b,%b ", a1[7:3], a1[2:0], a2[7:3], a2[2:0], temp[15:3], temp[2:0]);
 temp = b1 - b2;
 $display ("b.) %0b,%b - %0b,%b = %0b,%b", b1[7:3], b1[2:0], b2[7:3], b2[2:0], temp[15:3], temp[2:0]);
 temp = c1 * c2;
 $display("c.) %0b,%b * %0b,%b = %0b,%b", c1[7:3], c1[2:0], c2[7:3], c2[2:0], temp[15:6], temp[5:0]);
 temp = d1/d2;
 $display("d.) %0b,%b / %0b,%b = %0b", d1[7:2], d1[1:0], d2[7:2], d2[1:0], temp); // somente o quociente
 temp = e1 % e2;
 $display("e.) %0b %% %0b = %0b", e1, e2, temp);

 end // main
endmodule // Guia_0205

// Teste e Resultados

// Guia 02 - Ex05b
/*
Guia_0205 - Tests
a.) 100,011 + 10,010 = 110,101
b.) 1010,010 - 11,011 = 110,111
c.) 101,101 * 10,101 = 1110,110001
d.) 10101,01 / 11,11 = 101
e.) 1101101 % 1101 = 101
*/