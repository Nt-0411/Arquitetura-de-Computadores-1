/*
 Guia_0405.v
 902435 - Natan Franca Santa Rita
*/

// ---------------------
// TRUTH TABLE
// --------------------

// ---------------------
// -- expression 
// ---------------------


module SoP_PoS_a (output sop, output pos, input x, y);
    assign sop = (~x & y);
    assign pos = (x | y) & (~x | y) & (~x | ~y);
endmodule // SoP_PoS_a

module SoP_PoS_b (output sop, output pos, input x, y);
    assign sop = (~x & ~y) | (~x & y) | (x & y);
    assign pos = (~x | y);
endmodule // SoP_PoS_b

module SoP_PoS_c (output sop, output pos, input x, y, z);
    assign sop = (~x & ~y & ~z) | (~x & ~y & z) | (~x & y & z) | (x & ~y & ~z) | (x & y & z);
    assign pos = (x | ~y | z) & (~x | y | ~z) & (~x | ~y | z);
endmodule // SoP_PoS_c

module Sop_Pos_d (output sop, output pos, input x, y, z);
    assign sop = (~x & ~y & ~z) | (~x & ~y & z) | (~x & y & ~z) | (x & ~y & ~z) | (x & ~y & z) | (x & y & ~z);
    assign pos = (x | ~y | ~z) & (~x | ~y | ~z);
endmodule // Sop_Pos_d

module Sop_Pos_e (output sop, output pos, input x, y, w, z);
    assign sop = (~x & ~y & ~w & ~z) | (~x & ~y & ~w & z) | (~x & y & ~w & z) | (~x & y & w & ~z) | (x & ~y & w & ~z) | (x & ~y & w & z) | (x & y & w & z);
    assign pos = (x | y | ~w | z) & (x | y | ~w | ~z) & (x | ~y | w | z) & (x | ~y | ~w | ~z) & (~x | y | w | z) & (~x | y | w | ~z) & (~x | ~y | w | z) & (~x | ~y | w | ~z) & (~x | ~y | ~w | z);
endmodule // Sop_Pos_e

// ---------------------
// -- test_module
// ---------------------
module test_module;
    reg x, y, w, z;
    wire s1a, s2a, s1b, s2b, s1c, s2c, s1d, s2d, s1e, s2e;

    // instancias
    SoP_PoS_a A  (s1a, s2a, x, y);
    SoP_PoS_b B  (s1b, s2b, x, y);
    SoP_PoS_c C  (s1c, s2c, x, y, z);  
    Sop_Pos_d D  (s1d, s2d, x, y, z);  
    Sop_Pos_e E  (s1e, s2e, x, y, w, z);
    
    // valores iniciais
    initial begin: start
        x=1'bx; y=1'bx; z=1'bx ; w=1'bx;
    end
    
    // parte principal
    initial begin: main
        // identificacao
        $display("Guia_0405 - Natan Franca Santa Rita - 902435");
        $display("Test boolean expression");
        $display("s1 => SoP  | s2 => PoS");
        $display("\nLetras a, b ");
        $display("X Y =  s1A  s2A | s1B  s2B");
        $monitor("%b %b =   %b    %b  |  %b    %b", x, y, s1a, s2a, s1b, s2b);
        
        #1 x=0; y=0;
        #1 x=0; y=1;
        #1 x=1; y=0;
        #1 x=1; y=1;
        
        #1 $monitoroff;
        $display("----------------------------------------");
                                    
        $display("\nLetras c, d ");
        $display("X Y Z =  s1C  s2C | s1D  s2D");
        $monitor("%b %b %b =   %b    %b  |  %b    %b", x, y, z, s1c, s2c, s1d, s2d);
        $monitoron;
        
        #1 x=0; y=0; z=0;
        #1 x=0; y=0; z=1;
        #1 x=0; y=1; z=0;       
        #1 x=0; y=1; z=1;
        #1 x=1; y=0; z=0;
        #1 x=1; y=0; z=1;
        #1 x=1; y=1; z=0;
        #1 x=1; y=1; z=1;
        
        #1 $monitoroff;
        $display("----------------------------------------");

        $display("\nLetra e");
        $display("X Y W Z =  s1E  s2E");
        $monitor("%b %b %b %b =   %b    %b", x, y, w, z, s1e, s2e);
        $monitoron;

        #1 x=0; y=0; w=0; z=0;
        #1 x=0; y=0; w=0; z=1;
        #1 x=0; y=0; w=1; z=0;
        #1 x=0; y=0; w=1; z=1;
        #1 x=0; y=1; w=0; z=0;
        #1 x=0; y=1; w=0; z=1;
        #1 x=0; y=1; w=1; z=0;
        #1 x=0; y=1; w=1; z=1;
        #1 x=1; y=0; w=0; z=0;
        #1 x=1; y=0; w=0; z=1;
        #1 x=1; y=0; w=1; z=0;
        #1 x=1; y=0; w=1; z=1;
        #1 x=1; y=1; w=0; z=0;
        #1 x=1; y=1; w=0; z=1;
        #1 x=1; y=1; w=1; z=0;
        #1 x=1; y=1; w=1; z=1;
    end

endmodule




// TESTE E RESULTADO
// GUIA_0405 - Exercicio 05

/*
Guia_0405 - Natan Franca Santa Rita - 902435
Test boolean expression
s1 => SoP  | s2 => PoS

Letras a, b
X Y =  s1A  s2A | s1B  s2B
x x =   x    x  |  x    x
0 0 =   0    0  |  1    1
0 1 =   1    1  |  1    1
1 0 =   0    0  |  0    0
1 1 =   0    0  |  1    1
----------------------------------------

Letras c, d
X Y Z =  s1C  s2C | s1D  s2D
1 1 x =   x    x  |  x    x
0 0 0 =   1    1  |  1    1
0 0 1 =   1    1  |  1    1
0 1 0 =   0    0  |  1    1
0 1 1 =   1    1  |  0    0
1 0 0 =   1    1  |  1    1
1 0 1 =   0    0  |  1    1
1 1 0 =   0    0  |  1    1
1 1 1 =   1    1  |  0    0
----------------------------------------

Letra e
X Y W Z =  s1E  s2E
1 1 x 1 =   x    x
0 0 0 0 =   1    1
0 0 0 1 =   1    1
0 0 1 0 =   0    0
0 0 1 1 =   0    0
0 1 0 0 =   0    0
0 1 0 1 =   1    1
0 1 1 0 =   1    1
0 1 1 1 =   0    0
1 0 0 0 =   0    0
1 0 0 1 =   0    0
1 0 1 0 =   1    1
1 0 1 1 =   1    1
1 1 0 0 =   0    0
1 1 0 1 =   0    0
1 1 1 0 =   0    0
1 1 1 1 =   1    1
*/