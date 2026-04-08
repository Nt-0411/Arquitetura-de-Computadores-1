/*
 Guia_0304.v
 902435 - Natan Franca Santa Rita
*/

module Guia_0304;
// define data
 reg signed [5:0] a1 = 6'b1_1011; // binary
 reg signed [5:0] a2 = 6'b0_1101; // binary
 reg signed [5:0] res_a = 0; // binary

 reg signed [8:0] b1 = 9'b0_0101_1001; // binary
 reg signed [8:0] b2 = 9'b0_0010_1100; // binary
 reg signed [8:0] res_b = 0; // binary
 integer b1_int = 0;
 real b1_real = 0.0;
 integer b2_int = 0;
 real b2_real =0.0;
 integer res_int = 0;
 real res_real = 0.0;

 integer c1_int = 312; //quartenario
 integer c2_int = 123; //quartenario
 reg signed [7:0] c1 = 0; // binary
 reg signed [7:0] c2 = 0; // binary
 reg signed [7:0] res_c = 0; // binary

 reg signed [8:0] d1 = 9'o754; // octal
 reg signed [8:0] d2 = 9'o367; // octal
 reg signed [8:0] res_d = 0;    // binary

 reg signed [15:0] e1 = 16'hA85; // hexad
 reg signed [15:0] e2 = 16'hC14; // hexa
 reg signed [15:0] res_e = 0;    // binary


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

function integer BinToBase4;
    input integer x;
    integer temp, mult, res;
    begin
    temp = x;
    res = 0;
    mult = 1;
    while (temp > 0) 
    begin
        res = res + (temp % 4) * mult;
        temp = temp / 4;
        mult = mult * 10;
    end // end while
    BinToBase4 = res;
    end
  endfunction

// actions
 initial
 begin : main
 $display ( "Guia_0304 - Tests" );
 res_a = a1 - a2;
 $display("a.) %b(2) - %b(2) = %b(2) --> %0d(10) - %0d(10) = %0d(10)", a1, a2, res_a, a1, a2, res_a);

 res_b = b1 - b2;
 b1_int = b1;
 b1_real = b1_int;
 b1_real = b1_real/16.0; // 4 casas decimais --> 2^4
 b2_int = b2;
 b2_real = b2_int;
 b2_real = b2_real /16.0;
 res_int = res_b;
 res_real = res_int ;
 res_real = res_real/16.0;
 $display("b.) %0b,%0b(2) - %0b,%0b(2) = %0b,%0b(2) --> %0.4f(10) - %0.4f(10) = %0.4f(10)", b1[8:4], b1[3:0],  b2[8:4], b2[3:0], 
 res_b[8:4], res_b[3:0], b1_real, b2_real, res_real);

 c1 = Base4toBin(c1_int);
 c2 = Base4toBin(c2_int);
 res_c = c1 - c2;
 $display("c.) %5d(4) - %5d(4) = %5d(4) --> %0d(10) - %0d(10) = %0d(10)", c1_int, c2_int, BinToBase4(res_c), c1, c2, res_c);

 res_d = d1 - d2;
 $display("d.) %o(8) - %o(8) = %o(8) --> %0d(10) - %0d(10) = %0d(10)", d1, d2, res_d, d1, d2, res_d);

 res_e = e1 - e2;
 $display("e.) %0h(16) - %0h(16) = -%0h(16) --> %0d(10) - %0d(10) = %0d(10)", e1, e2, ~res_e + 1, e1, e2, res_e);
 end // main
endmodule // Guia_0304


// Teste e Resultados
// Guia 03 - Ex04b

/*
Guia_0304 - Tests
a.) 011011(2) - 001101(2) = 001110(2) --> 27(10) - 13(10) = 14(10)
b.) 101,1001(2) - 10,1100(2) = 10,1101(2) --> 5.5625(10) - 2.7500(10) = 2.8125(10)
c.)   312(4) -   123(4) =   123(4) --> 54(10) - 27(10) = 27(10)
d.) 754(8) - 367(8) = 365(8) --> -20(10) - 247(10) = 245(10)
e.) a85(16) - c14(16) = -18f(16) --> 2693(10) - 3092(10) = -399(10)
*/