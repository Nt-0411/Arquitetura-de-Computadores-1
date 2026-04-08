/*
 Guia_0305.v
 902435 - Natan Franca Santa Rita
*/

module Guia_0305;
// define data
 reg [7:0] a1 = 8'b00110001 ; // binary
 reg [7:0] a2 = 8'b00001011 ; // binary
 reg [7:0] res_a = 0 ; // binary
 
 reg [7:0] b1 = 8'b0101_1101; // binary
 reg [7:0] b2 = 8'b0100_1100; // binary
 reg [7:0] res_b = 0 ; // binary

 integer c1_int = 132;
 reg [7:0] c1 = 8'b0 ; // binary
 reg [7:0] c2 = 8'h7a ; // binary
 reg [7:0] res_c = 0 ; // binary
 reg [7:0] res_c4 = 0;

 reg [7:0] d1 = 8'h72 ; // binary
 reg [7:0] d2 = 8'b01011101 ; // binary
 reg [7:0] res_d = 0 ; // binary

 reg [7:0] e1 = 8'h6d ; // binary
 reg [7:0] e2 = 8'h7e ; // binary
 reg [7:0] res_e = 0 ; // binary
 reg [7:0] res_e16 = 0 ; // binary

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
 $display ( "Guia_0305 - Tests" );
 res_a = a1 + (~a2 + 1);
 $display ("a.) %0b(2) - %0b(2) =>",a1, a2);
 $display("a.) %8b - %8b = %8b(2) \n", a1, a2, res_a);

 res_b = b1 + (~b2 + 1);
 $display ("b.) %4b,%4b(2) - %0o,%0o(8) =>",b1[7:4], b1[3:0], b2[7:4], b2[3:1]);
 $display("=> %4b,%4b - %4b,%4b = %4b,%4b(2) \n", b1[7:4], b1[3:0], b2[7:4], b2[3:0], res_b[7:4], res_b[3:0]);

 c1 = Base4toBin(c1_int);
 res_c = c1 + (~c2 + 1);
 res_c4 = ~res_c + 1;
 $display("c.) %0d(4) - %2h(16) =>", c1_int, c2);
 $display("=> %8b - %8b = %8b(2) => -%0d%0d%0d%0d(4)\n", c1, c2, res_c, res_c4[7:6],res_c4[5:4],res_c4[3:2],res_c4[1:0]);

 res_d = d1 + (~d2 + 1); //Overflow
  $display("d.) %0h(16) - %0b(2) =>", d1, d2);
 $display("=> %8b - %8b = %8b(2) => +%0h \n", d1, d2, res_d, res_d); 

 res_e = e1 + (~e2 + 1);
 res_e16 = ~res_e +1;
 $display("e.) %0h - %0h => ", e1, e2);
 $display("=> %8b - %8b = %8b(2) => -%0h", e1, e2, res_e, res_e16);
 end // main
endmodule // Guia_0305

// Teste e Resultados
// Guia 03 - Ex05b

/*
Guia_0305 - Tests
a.) 110001(2) - 1011(2) =>
a.) 00110001 - 00001011 = 00100110(2)

b.) 0101,1101(2) - 4,6(8) =>
=> 0101,1101 - 0100,1100 = 0001,0001(2)

c.) 132(4) - 7a(16) =>
=> 00011110 - 01111010 = 10100100(2) => -1130(4)

d.) 72(16) - 1011101(2) =>
=> 01110010 - 01011101 = 00010101(2) => +15

e.) 6d - 7e =>
=> 01101101 - 01111110 = 11101111(2) => -11
*/