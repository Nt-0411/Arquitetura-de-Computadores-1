// -------------------------
// Guia_0802 - FULL SUBTRACTOR
// Nome: Natan França Santa Rita 
// Matricula: 902435
// -------------------------
// -------------------------
// half subtractor
// -------------------------
module halfSubtractor (output s1, // borrow (vem-um)
 output s0, // difference (diferença)
 input a,
 input b);
// descrever por portas
wire not_a;

not NOT1 ( not_a, a );
xor XOR1 ( s0, a, b );
and AND1 ( s1, not_a, b );
endmodule // halfSubtractor

// -------------------------
// full subtractor
// -------------------------
module fullSubtractor ( output s1, // borrowOut
 output s0, // difference
 input a,
 input b,
 input borrowIn );
  // definir dados locais
  wire borrow_or0;
  wire borrow_or1;
  wire diffHalf;

// descrever por portas e/ou modulos
    halfSubtractor HS1 (borrow_or0, diffHalf, a, b);
    halfSubtractor HS2 (borrow_or1, s0, diffHalf, borrowIn);
    or OR1 (s1, borrow_or0, borrow_or1);

endmodule // fullSubtractor

// -------------------------
// Subtractor Cascata 6bits
// -------------------------
module subtractor6bits (
    output [5:0] s,     
    output borrowOut, 
    input [5:0] a, 
    input [5:0] b
);

    wire [4:0] borrow;

    fullSubtractor FS0 (borrow[0],     s[0], a[0], b[0], 1'b0);
    fullSubtractor FS1 (borrow[1],     s[1], a[1], b[1], borrow[0]);
    fullSubtractor FS2 (borrow[2],     s[2], a[2], b[2], borrow[1]);
    fullSubtractor FS3 (borrow[3],     s[3], a[3], b[3], borrow[2]);
    fullSubtractor FS4 (borrow[4],     s[4], a[4], b[4], borrow[3]);
    fullSubtractor FS5 (borrowOut, s[5], a[5], b[5], borrow[4]);
endmodule // subtractor6bits

module test_fullSubtractor;
// ------------------------- definir dados
 reg [5:0] x;
 reg [5:0] y; 

 wire [6:0] diferenca;
 wire borrowOut;

 wire signed [5:0] diff_signed;

 subtractor6bits SUBTRACTOR (diferenca[5:0], borrowOut, x, y);

 assign diferenca[6] = borrowOut;
 assign diff_signed = diferenca[5:0];
// ------------------------- parte principal
initial begin
 $display("Guia_0802 - Natan Franca Santa Rita - 902435");
 $display("Test ALU's full subtractor 6b");
 $display("   x   -    y   =  diferenca  ||  DiferencaDecimal"); 


// projetar testes do subtrator completo
$monitor("%b - %b =  %b   ||  %0d - %0d = %0d", x, y, diferenca, x, y, diff_signed);
        
        x = 6'b000000; y = 6'b000000;
        #1 x = 6'b000011; y = 6'b000001; 
        #1 x = 6'b000101; y = 6'b000011; 
        #1 x = 6'b011111; y = 6'b000001; 
        #1 x = 6'b011111; y = 6'b011111; 
        #1 x = 6'b111111; y = 6'b011111; 
        #1 x = 6'b000001; y = 6'b000011;
        #1 x = 6'b000011; y = 6'b000101; 
        #1 x = 6'b000001; y = 6'b011111; 
        #1 x = 6'b011111; y = 6'b011111; 
        #1 x = 6'b011111; y = 6'b111111;
end
endmodule // test_fullSubtractor



//Teste e Resultados 

/*Guia_0802 - Natan Franca Santa Rita - 902435
Test ALU's full subtractor 6b
   x   -    y   =  diferenca  ||  DiferencaDecimal
000000 - 000000 =  0000000   ||  0 - 0 = 0
000011 - 000001 =  0000010   ||  3 - 1 = 2
000101 - 000011 =  0000010   ||  5 - 3 = 2
011111 - 000001 =  0011110   ||  31 - 1 = 30
011111 - 011111 =  0000000   ||  31 - 31 = 0
111111 - 011111 =  0100000   ||  63 - 31 = -32
000001 - 000011 =  1111110   ||  1 - 3 = -2
000011 - 000101 =  1111110   ||  3 - 5 = -2
000001 - 011111 =  1100010   ||  1 - 31 = -30
011111 - 011111 =  0000000   ||  31 - 31 = 0
*/