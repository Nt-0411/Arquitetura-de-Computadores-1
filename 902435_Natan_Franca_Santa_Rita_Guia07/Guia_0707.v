// -------------------------
// Guia_0707 - GATES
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
// Comparador de 1 bit 
// -------------------------
module comp_1bit(output maior, output menor, output igual, input a, input b);
    wire not_a, not_b, w_and_eq1, w_and_eq2;
    
    not NOT_A (not_a, a);
    not NOT_B (not_b, b);
    
    and AND_MAIOR (maior, a, not_b);
    
    and AND_MENOR (menor, not_a, b);
    
    and AND_EQ1 (w_and_eq1, a, b);
    and AND_EQ2 (w_and_eq2, not_a, not_b);
    or  OR_IGUAL (igual, w_and_eq1, w_and_eq2);
endmodule // comp_1bit

// -------------------------
// lu_07 
// -------------------------
module lu_07 (output s, input [3:0] a, input [3:0] b, input select);
    
    wire g3, g2, g1, g0; 
    wire l3, l2, l1, l0; 
    wire e3, e2, e1, e0; 
    
    // Instanciar 4 comparadores de 1 bit
    comp_1bit C3 (g3, l3, e3, a[3], b[3]);
    comp_1bit C2 (g2, l2, e2, a[2], b[2]);
    comp_1bit C1 (g1, l1, e1, a[1], b[1]);
    comp_1bit C0 (g0, l0, e0, a[0], b[0]);

    // Lógica para A > B 
    wire w_g2, w_g1, w_g0;
    wire A_maior_B;
    and AND_G2 (w_g2, e3, g2);
    and AND_G1 (w_g1, e3, e2, g1);
    and AND_G0 (w_g0, e3, e2, e1, g0);
    or  OR_MAIOR (A_maior_B, g3, w_g2, w_g1, w_g0);

    // Lógica para A < B 
    wire w_l2, w_l1, w_l0;
    wire A_menor_B;
    and AND_L2 (w_l2, e3, l2);
    and AND_L1 (w_l1, e3, e2, l1);
    and AND_L0 (w_l0, e3, e2, e1, l0);
    or  OR_MENOR (A_menor_B, l3, w_l2, w_l1, w_l0);

    mux MUX_FINAL (s, A_maior_B, A_menor_B, select);

endmodule // lu_07

// -------------------------
// test_lu_07
// -------------------------
module test_lu_07;
    reg [3:0] x;
    reg [3:0] y;
    reg s;
    wire z;

    lu_07 LU1 (z, x, y, s);

    initial begin
        $display("Guia_0707 - Natan Franca Santa Rita - 902435"); 
        $display("Test LU's module "); 
        $display("   x      y    sel  z"); 

        $monitor("%4b   %4b    %1b   %1b", x, y, s, z); 

        x = 4'b0101; y = 4'b0101; s = 1'b0; 
        #1 s = 1'b1;
        #1 x = 4'b1001; y = 4'b0100; s = 1'b0; 
        #1 s = 1'b1;                           
        #1 x = 4'b0011; y = 4'b1100; s = 1'b0; 
        #1 s = 1'b1;                          
        #1 x = 4'b0110; y = 4'b0111; s = 1'b0; 
        #1 s = 1'b1;                          

    end
endmodule // test_lu_07

//TESTE E RESULTADOS
/*
Guia_0707 - Natan Franca Santa Rita - 902435
Test LU's module 
   x      y    sel  z
0101   0101    0   0
0101   0101    1   0
1001   0100    0   1
1001   0100    1   0
0011   1100    0   0
0011   1100    1   1
0110   0111    0   0
0110   0111    1   1
*/