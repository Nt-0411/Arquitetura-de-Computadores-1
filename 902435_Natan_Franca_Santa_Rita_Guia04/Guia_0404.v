/*
 Guia_0404.v
 902435 - Natan Franca Santa Rita
*/

// ---------------------
// TRUTH TABLE
// --------------------

// ---------------------
// -- expression 
// ---------------------
module PoS_a (output s1, output s2, input x, y, z);
    assign s1 = (x | y | ~z) & (x | ~y | z) & (x | ~y | ~z) & (~x | ~y | z);
    assign s2 = (~y | z) & (x | ~z);
endmodule // PoS_a 

module PoS_b (output s1, output s2, input x, y, z);
    assign s1 = (x | y | z) & (x | ~y | z) & (x | ~y | ~z) & (~x | y | z);
    assign s2 = (y | z) & (x | ~y);
endmodule // PoS_b

module PoS_c (output s1, output s2, input x, y, w, z);
    assign s1 = (x | y | w | z) & (x | y | w | ~z) & (x | y | ~w | z) & (x | ~y | w | ~z) & (x | ~y | ~w | z) & (x | ~y | ~w | ~z) & (~x | y | ~w | ~z) & (~x | ~y | w | ~z);
    assign s2 = (x | y | w) & (x | ~w | z) & (x | ~y | ~z) & (~y | w | ~z) & (~x | y | ~w | ~z);
endmodule // PoS_c

module PoS_d (output s1, output s2, input x, y, w, z);
    assign s1 = (x | y | w | ~z) & (x | y | ~w | z) & (x | ~y | w | z) & (x | ~y | w | ~z) & (~x | y | w | z) & (~x | ~y | w | z) & (~x | ~y | w | ~z);
    assign s2 = (x | w | ~z) & (~y | w) & (~x | w | z) & (x | y | ~w | z);
endmodule // PoS_d

module PoS_e (output s1, output s2, input x, y, w, z);
    assign s1 = (x | y | w | z) & (x | y | w | ~z) & (x | y | ~w | z) & (x | y | ~w | ~z) & (x | ~y | ~w | ~z) & (~x | y | ~w | ~z) & (~x | ~y | ~w | ~z);
    assign s2 = (x | y) & (~w | ~z);
endmodule // PoS_e

// ---------------------
// -- test_module
// ---------------------
module test_module;
    reg x, y, w, z;
    wire s1a, s2a, s1b, s2b, s1c, s2c, s1d, s2d, s1e, s2e;

    // instancias
    PoS_a PoSA  (s1a, s2a, x, y, z);
    PoS_b PoSB  (s1b, s2b, x, y, z);
    PoS_c PoSC  (s1c, s2c, x, y, w, z);  
    PoS_d PoSD  (s1d, s2d, x, y, w, z);  
    PoS_e PoSE  (s1e, s2e, x, y, w, z);
    
    // valores iniciais
    initial begin: start
        x=1'bx; y=1'bx; z=1'bx ; w=1'bx;
    end
    
    // parte principal
    initial begin: main
        // identificacao
        $display("Guia_0404 - Natan Franca Santa Rita - 902435");
        $display("Test boolean expression");
        $display("\na) F (X,Y,Z) = P{ M ( 1, 2, 3, 6 ) \n"); 
        $display("\nb) F (X,Y,Z) = P{ M ( 0, 2, 3, 4 ) \n");

        // monitoramento
        $display("X Y Z =  s1A  s2A | s1B  s2B");
        $monitor("%b %b %b =   %b    %b  |  %b    %b", x, y, z, s1a, s2a, s1b, s2b);
        
        // sinalizacao
        #1 x=0; y=0; z=0;
        #1 x=0; y=0; z=1;
        #1 x=0; y=1; z=0;       
        #1 x=0; y=1; z=1;
        #1 x=1; y=0; z=0;
        #1 x=1; y=0; z=1;
        #1 x=1; y=1; z=0;
        #1 x=1; y=1; z=1;
        #1 $monitoroff;

        $display("\n-------------------------------------------------------------------------------------");

        $display("\nc) F (X,Y,W,Z) = P{ M ( 0, 1, 2, 5, 6, 7, 11, 13 ) \n");
        $display("\nd) F (X,Y,W,Z) = P{ M ( 1, 2, 4, 5, 8, 12, 13 ) \n");
        $display("\ne) F (X,Y,W,Z) = P{ M ( 0, 1, 2, 3, 7, 11, 15 ) \n");

        $display("X Y W Z =  s1C  s2C  | s1D  s2D  | s1E  s2E");
        $monitor("%b %b %b %b =    %b    %b  |  %b    %b   |  %b    %b ", x, y, w, z, s1c, s2c, s1d, s2d, s1e, s2e);
        $monitoron;

         // sinalizacao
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
// GUIA_0404 - Exercicio 04

/*
Guia_0404 - Natan Franca Santa Rita - 902435
Test boolean expression

a) F (X,Y,Z) = P{ M ( 1, 2, 3, 6 )


b) F (X,Y,Z) = P{ M ( 0, 2, 3, 4 )

X Y Z =  s1A  s2A | s1B  s2B
x x x =   x    x  |  x    x
0 0 0 =   1    1  |  0    0
0 0 1 =   0    0  |  1    1
0 1 0 =   0    0  |  0    0
0 1 1 =   0    0  |  0    0
1 0 0 =   1    1  |  0    0
1 0 1 =   1    1  |  1    1
1 1 0 =   0    0  |  1    1
1 1 1 =   1    1  |  1    1

-------------------------------------------------------------------------------------

c) F (X,Y,W,Z) = P{ M ( 0, 1, 2, 5, 6, 7, 11, 13 )


d) F (X,Y,W,Z) = P{ M ( 1, 2, 4, 5, 8, 12, 13 )


e) F (X,Y,W,Z) = P{ M ( 0, 1, 2, 3, 7, 11, 15 )

X Y W Z =  s1C  s2C  | s1D  s2D  | s1E  s2E
1 1 x 1 =    x    x  |  x    x   |  x    x
0 0 0 0 =    0    0  |  1    1   |  0    0
0 0 0 1 =    0    0  |  0    0   |  0    0
0 0 1 0 =    0    0  |  0    0   |  0    0
0 0 1 1 =    1    1  |  1    1   |  0    0
0 1 0 0 =    1    1  |  0    0   |  1    1
0 1 0 1 =    0    0  |  0    0   |  1    1
0 1 1 0 =    0    0  |  1    1   |  1    1
0 1 1 1 =    0    0  |  1    1   |  0    0
1 0 0 0 =    1    1  |  0    0   |  1    1
1 0 0 1 =    1    1  |  1    1   |  1    1
1 0 1 0 =    1    1  |  1    1   |  1    1
1 0 1 1 =    0    0  |  1    1   |  0    0
1 1 0 0 =    1    1  |  0    0   |  1    1
1 1 0 1 =    0    0  |  0    0   |  1    1
1 1 1 0 =    1    1  |  1    1   |  1    1
1 1 1 1 =    1    1  |  1    1   |  0    0
*/