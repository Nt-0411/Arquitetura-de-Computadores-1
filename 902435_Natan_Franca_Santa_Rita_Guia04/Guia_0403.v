/*
 Guia_0403.v
 902435 - Natan Franca Santa Rita
*/

// ---------------------
// TRUTH TABLE
// --------------------

// ---------------------
// -- expression 
// ---------------------
module SoP_a (output s1, output s2, input x, y, z);
    assign s1 = (~x & ~y & z) | (~x & y & z) | (x & ~y & ~z) | (x & y & ~z);
    assign s2 = (~x & z) | (x & ~z);
endmodule // SoP_a 

module SoP_b (output s1, output s2, input x, y, z);
    assign s1 = (~x & ~y & z) | (~x & y & z) | (x & y & ~z) | (x & y & z);
    assign s2 = (~x & z) | (x & y);
endmodule // SoP_b

module SoP_c (output s1, output s2, input x, y, w, z);
    assign s1 = (~x & ~y & ~w & z) | (~x & ~y & w & ~z) | (~x & ~y & w & z) | (~x & y & w & ~z) | (~x & y & w & z) | (x & ~y & w & z) | (x & y & w & z);
    assign s2 = (w & z) | (~x & w) | (~x & ~y & z);
endmodule // SoP_c

module SoP_d (output s1, output s2, input x, y, w, z);
    assign s1 = (~x & ~y & ~w & ~z) | (~x & ~y & w & ~z) | (~x & y & ~w & ~z) | (~x & y & w & ~z) | (x & ~y & w & ~z) | (x & y & ~w & ~z) | (x & y & w & ~z);
    assign s2 = (~x & ~z) | (y & ~z) | (w & ~z);
endmodule // SoP_d

module SoP_e (output s1, output s2, input x, y, w, z);
    assign s1 = (~x & ~y & ~w & ~z) | (~x & ~y & ~w & z) | (~x & y & w & z) | (x & ~y & ~w & z) | (x & y & w & z);
    assign s2 = (y & w & z) | (~x & ~y & ~w) | (~y & ~w & z);
endmodule // SoP_e

// ---------------------
// -- test_module
// ---------------------
module test_module;
    reg x, y, w, z;
    wire s1a, s2a, s1b, s2b, s1c, s2c, s1d, s2d, s1e, s2e;

    // instancias
    SoP_a SoPA  (s1a, s2a, x, y, z);
    SoP_b SoPB  (s1b, s2b, x, y, z);
    SoP_c SoPC  (s1c, s2c, x, y, w, z);  
    SoP_d SoPD  (s1d, s2d, x, y, w, z);  
    SoP_e SoPE  (s1e, s2e, x, y, w, z);
    
    // valores iniciais
    initial begin: start
        x=1'bx; y=1'bx; z=1'bx ; w=1'bx;
    end
    
    // parte principal
    initial begin: main
        // identificacao
        $display("Guia_0403 - Natan Franca Santa Rita - 902435");
        $display("Test boolean expression");
        $display("\na.) f (x,y,z) = SoP{ m ( 1, 3, 4, 6 )\n"); 
        $display("\nb.) f (x,y,z) = SoP{ m ( 1, 3, 4, 6 )\n");

        // monitoramento
        $display("x y z =  s1A  s2A | s1B  s2B");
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

        $display("\nc.) f (x,y,w,z) = SoP{ m ( 1, 2, 3, 6, 7, 11, 15\n");
        $display("\nd.) f (x,y,w,z) = SoP{ m ( 0, 2, 4, 6, 10, 12, 14 ) \n");
        $display("\ne.) f (x,y,w,z) = SoP{ m ( 0, 1, 7, 9, 15 )\n");

        $display("x y w z =  s1C  s2C  | s1D  s2D  | s1E  s2E");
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

    initial begin
        
    end
endmodule




// TESTE E RESULTADO
// GUIA_0403 - Exercicio 03

/*
Guia_0403 - Natan Franca Santa Rita - 902435
Test boolean expression

a.) f (x,y,z) = SoP{ m ( 1, 3, 4, 6 )


b.) f (x,y,z) = SoP{ m ( 1, 3, 4, 6 )

x y z =  s1A  s2A | s1B  s2B
x x x =   x    x  |  x    x
0 0 0 =   0    0  |  0    0
0 0 1 =   1    1  |  1    1
0 1 0 =   0    0  |  0    0
0 1 1 =   1    1  |  1    1
1 0 0 =   1    1  |  0    0
1 0 1 =   0    0  |  0    0
1 1 0 =   1    1  |  1    1
1 1 1 =   0    0  |  1    1

-------------------------------------------------------------------------------------

c.) f (x,y,w,z) = SoP{ m ( 1, 2, 3, 6, 7, 11, 15


d.) f (x,y,w,z) = SoP{ m ( 0, 2, 4, 6, 10, 12, 14 )


e.) f (x,y,w,z) = SoP{ m ( 0, 1, 7, 9, 15 )

x y w z =  s1A  s2A | s1B  s2B | s1C  s2C | s1D  s2D | s1E  s2E
1 1 x 1 =    x    x  |  0    0   |  x    x
0 0 0 0 =    0    0  |  1    1   |  1    1
0 0 0 1 =    1    1  |  0    0   |  1    1
0 0 1 0 =    1    1  |  1    1   |  0    0
0 0 1 1 =    1    1  |  0    0   |  0    0
0 1 0 0 =    0    0  |  1    1   |  0    0
0 1 0 1 =    0    0  |  0    0   |  0    0
0 1 1 0 =    1    1  |  1    1   |  0    0
0 1 1 1 =    1    1  |  0    0   |  1    1
1 0 0 0 =    0    0  |  0    0   |  0    0
1 0 0 1 =    0    0  |  0    0   |  1    1
1 0 1 0 =    0    0  |  1    1   |  0    0
1 0 1 1 =    1    1  |  0    0   |  0    0
1 1 0 0 =    0    0  |  1    1   |  0    0
1 1 0 1 =    0    0  |  0    0   |  0    0
1 1 1 0 =    0    0  |  1    1   |  0    0
1 1 1 1 =    1    1  |  0    0   |  1    1
*/