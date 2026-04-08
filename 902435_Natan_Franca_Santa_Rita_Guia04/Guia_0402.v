/*
 Guia_0402.v
 902435 - Natan Franca Santa Rita
*/

// ---------------------
// TRUTH TABLE
// --------------------

// ---------------------
// -- expression 
// ---------------------
module fxy_a (output s1, output s2, input x, y);
    assign s1 = ~x & ~(x | y);
    assign s2 = ~x & ~y;
endmodule // fxy_a 

module fxy_b (output s1, output s2, input x, y);
    assign s1 = (~x | y) | (~x & y);
    assign s2 = ~x | y;
endmodule // fxy_b

module fxy_c (output s1, output s2, input x, y);
    assign s1 = ~(x & y) & (~x | y);
    assign s2 = ~x;
endmodule // fxy_c

module fxy_d (output s1, output s2, input x, y);
    assign s1 = ~(~x & ~y) | ~(x | y);
    assign s2 = 1'b1;
endmodule // fxy_d

module fxyz_e (output s1, output s2, input x, y, z);
    assign s1 = (~y | ~x | z) & ~(y | x | ~z);
    assign s2 = ~x & ~y & z;
endmodule // fxyz_e

// ---------------------
// -- test_module
// ---------------------
module test_module;
    reg x, y, z;
    wire s1a, s2a, s1b, s2b, s1c, s2c, s1d, s2d, s1e, s2e;

    // instancias
    fxy_a FXYZA  (s1a, s2a, x, y);
    fxy_b FXYZB  (s1b, s2b, x, y);
    fxy_c FXYZC  (s1c, s2c, x, y);  
    fxy_d FXYZD  (s1d, s2d, x, y);  
    fxyz_e FXYZE  (s1e, s2e, x, y, z);
    
    // valores iniciais
    initial begin: start
        x=1'bx; y=1'bx; z=1'bx; 
    end
    
    // parte principal
    initial begin: main
        // identificacao
        $display("Guia_0402 - Natan Franca Santa Rita - 902435");
        $display("Test boolean expression");
        $display("\na.) ~x & ~(x | y) => ~x & ~y\n"); 
        $display("\nb.) (~x | y) | (~x & y) => ~x | y\n");
        $display("\nc.) ~(x & y) & (~x | y) => ~x\n");
        $display("\nd.) ~(~x & ~y) | ~(x | y) => 1\n");
        $display("\ne.) (~y | ~x | z) & ~(y | x | ~z) => ~x & ~y & z\n");

        
        // monitoramento
        $display("x y z =  s1A  s2A  s1B  s2B  s1C  s2C  s1D  s2D  s1E  s2E");
        $monitor("%b %b %b =   %b    %b    %b    %b    %b   %b    %b    %b     %b    %b ", x, y, z, s1a, s2a, s1b, s2b, s1c, s2c, s1d, s2d, s1e, s2e);
        $monitoron;
        
        // sinalizacao
        #1 x=0; y=0; z=0;
        #1 x=0; y=0; z=1;
        #1 x=0; y=1; z=0;
        #1 x=0; y=1; z=1;
        #1 x=1; y=0; z=0;
        #1 x=1; y=0; z=1;
        #1 x=1; y=1; z=0;
        #1 x=1; y=1; z=1;
    end
endmodule




// TESTE E RESULTADO
// GUIA_0402 - Exercicio 01

/*
Guia_0402 - Natan Franca Santa Rita - 902435
Test boolean expression

a.) ~x & ~(x | y) => ~x & ~y


b.) (~x | y) | (~x & y) => ~x | y


c.) ~(x & y) & (~x | y) => ~x


d.) ~(~x & ~y) | ~(x | y) => 1


e.) (~y | ~x | z) & ~(y | x | ~z) => ~x & ~y & z

x y z =  s1A  s2A  s1B  s2B  s1C  s2C  s1D  s2D  s1E  s2E
x x x =   x    x    x    x    x   x    x    1     x    x
0 0 0 =   1    1    1    1    1   1    1    1     0    0
0 0 1 =   1    1    1    1    1   1    1    1     1    1
0 1 0 =   0    0    1    1    1   1    1    1     0    0
0 1 1 =   0    0    1    1    1   1    1    1     0    0
1 0 0 =   0    0    0    0    0   0    1    1     0    0
1 0 1 =   0    0    0    0    0   0    1    1     0    0
1 1 0 =   0    0    1    1    0   0    1    1     0    0
1 1 1 =   0    0    1    1    0   0    1    1     0    0
*/