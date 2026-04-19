// -------------------------
// Guia_0803 - EQUAL COMPARATOR
// Nome: Natan França Santa Rita 
// Matricula: 902435
// -------------------------

// -------------------------
// 1bit equal comparator
// -------------------------
module bitEqual (
    output s, 
    input a,
    input b
);

xnor XNOR1 ( s, a, b );
endmodule // bitEqual

// -------------------------
// Equal Comparator 6bits
// -------------------------
module equal6bits (
    output s,       
    input [5:0] a, 
    input [5:0] b
);
    wire [5:0] eq;

    // Comparando bit a bit
    bitEqual BE0 (eq[0], a[0], b[0]);
    bitEqual BE1 (eq[1], a[1], b[1]);
    bitEqual BE2 (eq[2], a[2], b[2]);
    bitEqual BE3 (eq[3], a[3], b[3]);
    bitEqual BE4 (eq[4], a[4], b[4]);
    bitEqual BE5 (eq[5], a[5], b[5]);

    and AND_ALL (s, eq[0], eq[1], eq[2], eq[3], eq[4], eq[5]);

endmodule // equality6bits

// -------------------------
// Test Module
// -------------------------
module test_equality;
// ------------------------- definir dados
 reg [5:0] x;
 reg [5:0] y; 

 wire igual;
 wire [23:0] resp;

 equal6bits EQUALITY_COMP (igual, x, y);
 assign resp = igual ? "SIM" : "NAO";

// ------------------------- parte principal
initial begin
 $display("Guia_0803 - Natan Franca Santa Rita - 902435");
 $display("Test ALU's equality comparator 6b");
 $display("   x   ==    y   =  igual?  ||  Decimal (Igual?)"); 

$monitor("%b == %b =    %b     ||  %0d == %0d ? %s", x, y, igual, x, y, resp);
        
        x = 6'b000000; y = 6'b000000; 
        #1 x = 6'b000011; y = 6'b000001; 
        #1 x = 6'b011111; y = 6'b011111; 
        #1 x = 6'b101010; y = 6'b010101; 
        #1 x = 6'b111111; y = 6'b111111; 
        #1 x = 6'b000001; y = 6'b100000; 
end
endmodule // test_equality



//Teste e Resultados 

/*
Guia_0803 - Natan Franca Santa Rita - 902435
Test ALU's equality comparator 6b
   x   ==    y   =  igual?  ||  Decimal (Igual?)
000000 == 000000 =    1     ||  0 == 0 ? SIM
000011 == 000001 =    0     ||  3 == 1 ? NAO
011111 == 011111 =    1     ||  31 == 31 ? SIM
101010 == 010101 =    0     ||  42 == 21 ? NAO
111111 == 111111 =    1     ||  63 == 63 ? SIM
000001 == 100000 =    0     ||  1 == 32 ? NAO
*/