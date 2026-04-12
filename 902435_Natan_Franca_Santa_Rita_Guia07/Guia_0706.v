// -------------------------
// Guia_0706 - GATES
// Nome: Natan Franca Santa Rita
// Matricula: 902435
// -------------------------

// -------------------------
// multiplexer
// -------------------------
module mux (output s, 
            input a, 
            input b, 
            input select);
    // definir dados locais
    wire not_select;
    wire sa, sb;

    // descrever por portas
    not NOT1 (not_select, select);
    and AND1 (sa, a, not_select);
    and AND2 (sb, b, select);
    or  OR1  (s, sa, sb);
endmodule // mux

// -------------------------
// lu_06
// -------------------------
module lu_06 (output s, 
              input [3:0] a, 
              input [3:0] b, 
              input select);
    // definir dados locais
    wire [3:0] w_xnor; 
    wire [3:0] w_xor;  
    wire flag_equal;
    wire flag_diff;

    xnor XNOR0 (w_xnor[0], a[0], b[0]);
    xnor XNOR1 (w_xnor[1], a[1], b[1]);
    xnor XNOR2 (w_xnor[2], a[2], b[2]);
    xnor XNOR3 (w_xnor[3], a[3], b[3]);

    and AND_EQ (flag_equal, w_xnor[0], w_xnor[1], w_xnor[2], w_xnor[3]);

    xor XOR0 (w_xor[0], a[0], b[0]);
    xor XOR1 (w_xor[1], a[1], b[1]);
    xor XOR2 (w_xor[2], a[2], b[2]);
    xor XOR3 (w_xor[3], a[3], b[3]);

    or OR_DIFF (flag_diff, w_xor[0], w_xor[1], w_xor[2], w_xor[3]);

    mux MUX_FINAL (s, flag_equal, flag_diff, select);

endmodule // lu_06

// -------------------------
// test_lu_06
// -------------------------
module test_lu_06;
    // definir dados
    reg [3:0] x;
    reg [3:0] y;
    reg s;
    wire z;

    // instancia do modulo
    lu_06 LU1 (z, x, y, s);

    // parte principal
    initial
    begin: main
        $display("Guia_0706 - Natan Franca Santa Rita - 902435"); 
        $display("Test LU's module "); 
        $display("   x      y    sel  z"); 


        $monitor("%4b   %4b    %1b   %1b", x, y, s, z); 
        x = 4'b0000; y = 4'b0000; s = 1'b0; 
        #1 s = 1'b1;                        
        #1 x = 4'b1010; y = 4'b1010; s = 1'b0; 
        #1 s = 1'b1;                        
        #1 x = 4'b1010; y = 4'b1011; s = 1'b0;
        #1 s = 1'b1;                           
        #1 x = 4'b0000; y = 4'b1111; s = 1'b0; 
        #1 s = 1'b1;                        

    end // main
endmodule // test_lu_06

//TESTE E RESULTADOS
/*
Guia_0706 - Natan Franca Santa Rita - 902435
Test LU's module 
   x      y    sel  z
0000   0000    0   1
0000   0000    1   0
1010   1010    0   1
1010   1010    1   0
1010   1011    0   0
1010   1011    1   1
0000   1111    0   0
0000   1111    1   1
*/