/*
 Guia_0604.v
 902435 - Natan Franca Santa Rita
*/

// ---------------------
// -- expression simple
// ---------------------

module PoS_a (output s, input x, y, w, z);
    assign s = (y | ~w | z) & (x | ~y | ~z);
endmodule // PoS_a 

module PoS_b (output s, input x, y, w, z);
    assign s = (x | ~y | z) & (~y | ~w | z) & (~x | w | ~z);
endmodule // PoS_b

module PoS_c (output s, input x, y, w, z);
    assign s = (~y | w | z) & (~x | w | z) & (~y | ~w | ~z);
endmodule // PoS_c

module PoS_d (output s, input x, y, w, z);
    assign s = (x | w | ~z) & (~y | w | ~z) & (~x | ~w | ~z) & (x | ~y | ~w | z);
endmodule // PoS_d

module PoS_e (output s, input x, y, w, z);
    assign s = (~x | w | z) & (~y | ~w | z) & (y | ~w | ~z) & (x | ~w | z);
endmodule // PoS_e


// ---------------------
// -- test_module
// ---------------------
module test_module;
    reg x, y, w, z;
    integer cont;
    wire sa, sb, sc, sd, se;

    // instancias
    PoS_a modA (sa, x, y, w, z);
    PoS_b modB (sb, x, y, w, z);
    PoS_c modC (sc, x, y, w, z);  
    PoS_d modD (sd, x, y, w, z);  
    PoS_e modE (se, x, y, w, z);
    
    // valores iniciais
    initial begin: start
        x=1'bx; y=1'bx; w=1'bx; z=1'bx; cont=0;
    end
    
    // parte principal
    initial begin: main
        // identificacao
        $display("Guia_0604 - Natan Franca Santa Rita - 902435");
        $display("Test boolean expression - Ex 04");
        $display("a) F(X,Y,W,Z) = (Y+W'+Z) . (X+Y'+Z')"); 
        $display("b) F(X,Y,W,Z) = (X+Y'+Z) . (Y'+W'+Z) . (X'+W+Z')");
        $display("c) F(X,Y,W,Z) = (Y'+W+Z) . (X'+W+Z) . (Y'+W'+Z')");
        $display("d) F(X,Y,W,Z) = (X+W+Z') . (Y'+W+Z') . (X'+W'+Z') . (X+Y'+W'+Z)");
        $display("e) F(X,Y,W,Z) = (X'+W+Z) . (Y'+W'+Z) . (Y+W'+Z') . (X+W'+Z)\n");

        // monitoramento
        $display(" M| X Y W Z | sA sB sC sD sE");
        $monitor("%2d| %b %b %b %b |  %b  %b  %b  %b  %b", cont, x, y, w, z, sa, sb, sc, sd, se);
        
        #1 cont=0;  x=0; y=0; w=0; z=0;
        #1 cont=1;  x=0; y=0; w=0; z=1;
        #1 cont=2;  x=0; y=0; w=1; z=0;
        #1 cont=3;  x=0; y=0; w=1; z=1;
        #1 cont=4;  x=0; y=1; w=0; z=0;
        #1 cont=5;  x=0; y=1; w=0; z=1;
        #1 cont=6;  x=0; y=1; w=1; z=0;
        #1 cont=7;  x=0; y=1; w=1; z=1;
        #1 cont=8;  x=1; y=0; w=0; z=0;
        #1 cont=9;  x=1; y=0; w=0; z=1;
        #1 cont=10; x=1; y=0; w=1; z=0;
        #1 cont=11; x=1; y=0; w=1; z=1;
        #1 cont=12; x=1; y=1; w=0; z=0;
        #1 cont=13; x=1; y=1; w=0; z=1;
        #1 cont=14; x=1; y=1; w=1; z=0;
        #1 cont=15; x=1; y=1; w=1; z=1;
        #1 $monitoroff;

    end
endmodule

// TESTE E RESULTADO
// GUIA_0604 - Exercicio 04

/*
Guia_0604 - Natan Franca Santa Rita - 902435
Test boolean expression - Ex 04
a) F(X,Y,W,Z) = (Y+W'+Z) . (X+Y'+Z')
b) F(X,Y,W,Z) = (X+Y'+Z) . (Y'+W'+Z) . (X'+W+Z')
c) F(X,Y,W,Z) = (Y'+W+Z) . (X'+W+Z) . (Y'+W'+Z')
d) F(X,Y,W,Z) = (X+W+Z') . (Y'+W+Z') . (X'+W'+Z') . (X+Y'+W'+Z)
e) F(X,Y,W,Z) = (X'+W+Z) . (Y'+W'+Z) . (Y+W'+Z') . (X+W'+Z)

 M| X Y W Z | sA sB sC sD sE
 0| x x x x |  x  x  x  x  x
 0| 0 0 0 0 |  1  1  1  1  1
 1| 0 0 0 1 |  1  1  1  0  1
 2| 0 0 1 0 |  0  1  1  1  0
 3| 0 0 1 1 |  1  1  1  1  0
 4| 0 1 0 0 |  1  0  0  1  1
 5| 0 1 0 1 |  0  1  1  0  1
 6| 0 1 1 0 |  1  0  1  0  0
 7| 0 1 1 1 |  0  1  0  1  1
 8| 1 0 0 0 |  1  1  0  1  0
 9| 1 0 0 1 |  1  0  1  1  1
10| 1 0 1 0 |  0  1  1  1  1
11| 1 0 1 1 |  1  1  1  0  0
12| 1 1 0 0 |  1  1  0  1  0
13| 1 1 0 1 |  1  0  1  0  1
14| 1 1 1 0 |  1  0  1  1  0
15| 1 1 1 1 |  1  1  0  0  1
*/