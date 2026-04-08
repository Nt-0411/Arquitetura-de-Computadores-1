/*
 Guia_0603.v
 902435 - Natan Franca Santa Rita
*/


// ---------------------
// -- expression simple
// ---------------------
module SoP_a (output s, input x, y, w, z);
    assign s = (~x & ~w & z) | (~x & w & ~z) | (y & ~w & z) | (y & w & ~z);
endmodule // SoP_a 

module SoP_b (output s, input x, y, w, z);
    assign s = (~x & ~y & ~w) | (~x & w & z) | (x & y & z) | (x & ~w & z);
endmodule // SoP_b

module SoP_c (output s, input x, y, w, z);
    assign s = (~x & ~y & ~w) | (x & y & ~w) | (y & w & z) | (~y & w & ~z);
endmodule // SoP_c

module SoP_d (output s, input x, y, w, z);
    assign s = (x & y & ~z) | (~x & ~y & w) | (~x & y & z) | (~y & w & z);
endmodule // SoP_d

module SoP_e (output s, input x, y, w, z);
    assign s = (~x & ~y & ~w) | (~y & z) | (~x & y & w) | (x & ~w & z);
endmodule // SoP_e


// ---------------------
// -- test_module
// ---------------------
module test_module;
    reg x, y, w, z;
    integer cont;
    wire sa, sb, sc, sd, se;

    // instancias
    SoP_a modA (sa, x, y, w, z);
    SoP_b modB (sb, x, y, w, z);
    SoP_c modC (sc, x, y, w, z);  
    SoP_d modD (sd, x, y, w, z);  
    SoP_e modE (se, x, y, w, z);
    
    // valores iniciais
    initial begin: start
        x=1'bx; y=1'bx; w=1'bx; z=1'bx; cont=0;
    end
    
    // parte principal
    initial begin: main
        // identificacao
        $display("Guia_0603 - Natan Franca Santa Rita - 902435");
        $display("Test boolean expression - Ex 03");
        $display("a) f(x,y,w,z) = x'.w'.z + x'.w.z' + y.w'.z + y.w.z'"); 
        $display("b) f(x,y,w,z) = x'.y'.w' + x'.w.z + x.y.z + x.w'.z");
        $display("c) f(x,y,w,z) = x'.y'.w' + x.y.w' + y.w.z + y'.w.z'");
        $display("d) f(x,y,w,z) = x.y.z' + x'.y'.w + x'.y.z + y'.w.z");
        $display("e) f(x,y,w,z) = x'.y'.w' + y'.z + x'.y.w + x.w'.z\n");

        // monitoramento
        $display(" m | x y w z | sA sB sC sD sE");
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
// GUIA_0603 - Exercicio 03

/*
Guia_0603 - Natan Franca Santa Rita - 902435
Test boolean expression - Ex 03
a) f(x,y,w,z) = x'.w'.z + x'.w.z' + y.w'.z + y.w.z'
b) f(x,y,w,z) = x'.y'.w' + x'.w.z + x.y.z + x.w'.z
c) f(x,y,w,z) = x'.y'.w' + x.y.w' + y.w.z + y'.w.z'
d) f(x,y,w,z) = x.y.z' + x'.y'.w + x'.y.z + y'.w.z
e) f(x,y,w,z) = x'.y'.w' + y'.z + x'.y.w + x.w'.z

 m | x y w z | sA sB sC sD sE
 0| x x x x |  x  x  x  x  x
 0| 0 0 0 0 |  0  1  1  0  1
 1| 0 0 0 1 |  1  1  1  0  1
 2| 0 0 1 0 |  1  0  1  1  0
 3| 0 0 1 1 |  0  1  0  1  1
 4| 0 1 0 0 |  0  0  0  0  0
 5| 0 1 0 1 |  1  0  0  1  0
 6| 0 1 1 0 |  1  0  0  0  1
 7| 0 1 1 1 |  0  1  1  1  1
 8| 1 0 0 0 |  0  0  0  0  0
 9| 1 0 0 1 |  0  1  0  0  1
10| 1 0 1 0 |  0  0  1  0  0
11| 1 0 1 1 |  0  0  0  1  1
12| 1 1 0 0 |  0  0  1  1  0
13| 1 1 0 1 |  1  1  1  0  1
14| 1 1 1 0 |  1  0  0  1  0
15| 1 1 1 1 |  0  1  1  0  0
*/