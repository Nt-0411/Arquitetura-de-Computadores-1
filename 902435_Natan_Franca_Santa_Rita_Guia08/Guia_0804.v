// -------------------------
// Guia_0804 - DIFFERENT COMPARATOR
// Nome: Natan França Santa Rita 
// Matricula: 902435
// -------------------------

// -------------------------
// 1bit not equal comparator
// -------------------------
module bitDifferent (
    output s, 
    input a,
    input b
);

xor XOR1 ( s, a, b );
endmodule // bitDifferent

// -------------------------
// Not Equal Comparator 6bits
// -------------------------
module Different6bits (
    output s,       
    input [5:0] a, 
    input [5:0] b
);
    wire [5:0] neq;

    // Comparando bit a bit
    bitDifferent BNE0 (neq[0], a[0], b[0]);
    bitDifferent BNE1 (neq[1], a[1], b[1]);
    bitDifferent BNE2 (neq[2], a[2], b[2]);
    bitDifferent BNE3 (neq[3], a[3], b[3]);
    bitDifferent BNE4 (neq[4], a[4], b[4]);
    bitDifferent BNE5 (neq[5], a[5], b[5]);

    or OR_ALL (s, neq[0], neq[1], neq[2], neq[3], neq[4], neq[5]);

endmodule // Different6bits

// -------------------------
// Test Module
// -------------------------
module test_inequality;
// ------------------------- definir dados
 reg [5:0] x;
 reg [5:0] y; 

 wire desigual;
 wire [23:0] resp;

 Different6bits INEQUALITY_COMP (desigual, x, y);
 assign resp = desigual ? "SIM" : "NAO";

// ------------------------- parte principal
initial begin
 $display("Guia_0804 - Natan Franca Santa Rita - 902435");
 $display("Test ALU's different comparator 6b");
 $display("   x   !=    y   = desigual? ||  Decimal (Diferente?)"); 

$monitor("%b != %b =    %b      ||  %0d != %0d ? %s", x, y, desigual, x, y, resp);
        
        x = 6'b000000; y = 6'b000000; 
        #1 x = 6'b000011; y = 6'b000001; 
        #1 x = 6'b011111; y = 6'b011111; 
        #1 x = 6'b101010; y = 6'b010101; 
        #1 x = 6'b111111; y = 6'b111111; 
        #1 x = 6'b000001; y = 6'b100000; 
end
endmodule // test_different


//Teste e Resultados 
/*
Guia_0804 - Natan Franca Santa Rita - 902435
Test ALU's different comparator 6b
   x   !=    y   = desigual? ||  Decimal (Diferente?)
000000 != 000000 =    0      ||  0 != 0 ? NAO
000011 != 000001 =    1      ||  3 != 1 ? SIM
011111 != 011111 =    0      ||  31 != 31 ? NAO
101010 != 010101 =    1      ||  42 != 21 ? SIM
111111 != 111111 =    0      ||  63 != 63 ? NAO
000001 != 100000 =    1      ||  1 != 32 ? SIM
*/