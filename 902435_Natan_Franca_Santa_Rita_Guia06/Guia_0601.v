/*
 Guia_0601.v
 902435 - Natan Franca Santa Rita
*/


// ---------------------
// -- expression simple'
// ---------------------
module SoP_a (output s, input x, y, z);
    assign s = (~y & z) | (x & z);
endmodule // SoP_a 

module SoP_b (output s, input x, y, z);
    assign s = (~y & ~z) | (x & ~z);
endmodule // SoP_b

module SoP_c (output s, input x, y, z);
    assign s = (~y & z) | (x & ~z);
endmodule // SoP_c

module SoP_d (output s, input x, y, z);
    assign s = (x & ~y) | (~y & z) | (~x & y & ~z);
endmodule // SoP_d

module SoP_e (output s, input x, y, z);
    assign s = (~x & ~z) | (x & y);
endmodule // SoP_e


// ---------------------
// -- test_module
// ---------------------
module test_module;
    reg x, y, z;
    integer cont;
    wire sa, sb, sc, sd, se;

    // instancias
    SoP_a modA (sa, x, y, z);
    SoP_b modB (sb, x, y, z);
    SoP_c modC (sc, x, y, z);  
    SoP_d modD (sd, x, y, z);  
    SoP_e modE (se, x, y, z);
    
    // valores iniciais
    initial begin: start
        x=1'bx; y=1'bx; z=1'bx ; cont=0;
    end
    
    // parte principal
    initial begin: main
        // identificacao
        $display("Guia_0601 - Natan Franca Santa Rita - 902435");
        $display("Test boolean expression - Ex 01");
        $display("a) f(x,y,z) = y'.z + x.z"); 
        $display("b) f(x,y,z) = y'.z' + x.z'");
        $display("c) f(x,y,z) = y'.z + x.z'");
        $display("d) f(x,y,z) = x.y' + y'.z + x'.y.z'");
        $display("e) f(x,y,z) = x'.z' + x.y\n");

        // monitoramento
        $display("m|  x y z | sA sB sC sD sE");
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
// GUIA_0601 - Exercicio 01

/*
Guia_0601 - Natan Franca Santa Rita - 902435
Test boolean expression - Ex 01
a) f(x,y,z) = y'.z + x.z
b) f(x,y,z) = y'.z' + x.z'
c) f(x,y,z) = y'.z + x.z'
d) f(x,y,z) = x.y' + y'.z + x'.y.z'
e) f(x,y,z) = x'.z' + x.y

m|  x y z | sA sB sC sD sE
0|  x x x |  x  x  x  x  x
0|  0 0 0 |  0  1  0  0  1
1|  0 0 1 |  1  0  1  1  0
2|  0 1 0 |  0  0  0  1  1
3|  0 1 1 |  0  0  0  0  0
4|  1 0 0 |  0  1  1  1  0
5|  1 0 1 |  1  0  1  1  0
6|  1 1 0 |  0  1  1  0  1
7|  1 1 1 |  1  0  0  0  1
*/