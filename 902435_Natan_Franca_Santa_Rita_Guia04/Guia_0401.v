/*
 Guia_0401.v
 902435 - Natan Franca Santa Rita
*/

// ---------------------
// TRUTH TABLE
// --------------------

// ---------------------
// -- expression 
// ---------------------
module fxyz_a (output s, input x, y, z);
    assign s = x & ~(~y | ~z); 
endmodule // fxy_a 

module fxyz_b (output s, input x, y, z);
    assign s = ~(~x | y) & ~z;
endmodule // fxyz_b

module fxyz_c(output s, input  x,y, z);
     assign s = ~(x & y) & z;
endmodule // fxyz_c

module fxyz_d(output s, input x, y, z);
      assign s = ~(x & ~y) & ~z;
endmodule // fxyz_d

module fxyz_e(output s, input x, y, z);
        assign s = (~x | y) & ~(~y | z);
endmodule


// ---------------------
// -- test_module
// ---------------------
module test_module;
    reg x, y, z;
    wire sa, sb, sc, sd, se;

    // instancias
    fxyz_a FXYZA  (sa, x, y, z);
    fxyz_b FXYZB  (sb, x, y, z);
    fxyz_c FXYZC  (sc, x, y, z);  
    fxyz_d FXYZD  (sd, x, y, z);  
    fxyz_e FXYZE  (se, x, y, z);
    
    // valores iniciais
    initial begin: start
        x=1'bx; y=1'bx; z=1'bx; 
    end
    
    // parte principal
    initial begin: main
        // identificacao
        $display("Guia_0401 - Natan Franca Santa Rita - 902435");
        $display("Test boolean expression");
        $display("\na.) x & ~(~y | ~z) = s\n"); 
        $display("\nb.) ~(~x | y) & ~z = s\n"); 
        $display("\nc.) ~(x & y) & z = s\n");
        $display("\nd.) ~(x & ~y) & ~z = s\n");
        $display("\ne.) (~x | y) & ~(~y | z) = s\n");
        
        // monitoramento
        $display("x y z =  sA  sB  sC  sD  sE");
        $monitor("%b %b %b =  %b   %b   %b   %b   %b  ", x, y, z, sa, sb, sc, sd, se);
        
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
// GUIA_0401 - Exercicio 01

/*
Guia_0401 - Natan Franca Santa Rita - 902435
Test boolean expression

a.) x & ~(~y | ~z) = s


b.) ~(~x | y) & ~z = s


c.) ~(x & y) & z = s


d.) ~(x & ~y) & ~z = s


e.) (~x | y) & ~(~y | z) = s

x y z =  sA  sB  sC  sD  sE
x x x =  x   x   x   x   x
0 0 0 =  0   0   0   1   0
0 0 1 =  0   0   1   0   0
0 1 0 =  0   0   0   1   1
0 1 1 =  0   0   1   0   0
1 0 0 =  0   1   0   0   0
1 0 1 =  0   0   1   0   0
1 1 0 =  0   0   0   1   1
1 1 1 =  1   0   0   0   0
*/

