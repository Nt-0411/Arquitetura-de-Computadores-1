/*
 Guia_0602.v
 902435 - Natan Franca Santa Rita
*/


// ---------------------
// -- expression simple
// ---------------------
module PoS_a (output s, input x, y, z);
    assign s = (~x | y) & (y | ~z);
endmodule // PoS_a 

module PoS_b (output s, input x, y, z);
    assign s = (x | z) & (x | ~y);
endmodule // PoS_b

module PoS_c (output s, input x, y, z);
    assign s = (x | ~z) & (~y | z);
endmodule // PoS_c

module PoS_d (output s, input x, y, z);
    assign s = y;
endmodule // PoS_d

module PoS_e (output s, input x, y, z);
    assign s = (x | y) & (~x | ~z);
endmodule // PoS_e


// ---------------------
// -- test_module
// ---------------------
module test_module;
    reg x, y, z;
    integer cont;
    wire sa, sb, sc, sd, se;

    // instancias
    PoS_a modA (sa, x, y, z);
    PoS_b modB (sb, x, y, z);
    PoS_c modC (sc, x, y, z);  
    PoS_d modD (sd, x, y, z);  
    PoS_e modE (se, x, y, z);
    
    // valores iniciais
    initial begin: start
        x=1'bx; y=1'bx; z=1'bx ; cont=0;
    end
    
    // parte principal
    initial begin: main
        // identificacao
        $display("Guia_0602 - Natan Franca Santa Rita - 902435");
        $display("Test boolean expression - Ex 02");
        $display("a) F(X,Y,Z) = (X'+Y) . (Y+Z')"); 
        $display("b) F(X,Y,Z) = (X+Z) . (X+Y')");
        $display("c) F(X,Y,Z) = (X+Z') . (Y'+Z)");
        $display("d) F(X,Y,Z) = Y");
        $display("e) F(X,Y,Z) = (X+Y) . (X'+Z')\n");

        // monitoramento
        $display("M|  X Y Z | sA sB sC sD sE");
        $monitor("%0d|  %b %b %b |  %b  %b  %b  %b  %b", cont, x, y, z, sa, sb, sc, sd, se);
        
        // sinalizacao
        #1 cont=0; x=0; y=0; z=0;
        #1 cont=1; x=0; y=0; z=1;
        #1 cont=2; x=0; y=1; z=0;
        #1 cont=3; x=0; y=1; z=1;
        #1 cont=4; x=1; y=0; z=0;
        #1 cont=5; x=1; y=0; z=1;
        #1 cont=6; x=1; y=1; z=0;
        #1 cont=7; x=1; y=1; z=1;
        #1 $monitoroff;

    end
endmodule

// TESTE E RESULTADO
// GUIA_0602 - Exercicio 02

/*
Guia_0602 - Natan Franca Santa Rita - 902435
Test boolean expression - Ex 02
a) F(X,Y,Z) = (X'+Y) . (Y+Z')
b) F(X,Y,Z) = (X+Z) . (X+Y')
c) F(X,Y,Z) = (X+Z') . (Y'+Z)
d) F(X,Y,Z) = Y
e) F(X,Y,Z) = (X+Y) . (X'+Z')

M|  X Y Z | sA sB sC sD sE
0|  x x x |  x  x  x  x  x
0|  0 0 0 |  1  0  1  0  0
1|  0 0 1 |  0  1  0  0  0
2|  0 1 0 |  1  0  0  1  1
3|  0 1 1 |  1  0  0  1  1
4|  1 0 0 |  0  1  1  0  1
5|  1 0 1 |  0  1  1  0  0
6|  1 1 0 |  1  1  0  1  1
7|  1 1 1 |  1  1  1  1  0
*/