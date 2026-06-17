/*
 R_0202.v
 902435 - Natan Franca Santa Rita
*/

module SoP_FlipFlop_A (output Da, output Sa, output Ra, output Ta, input a, input b, input c);
    assign Da = (a & ~b) | (~a & b & ~c);
    assign Sa = (~a & b & ~c);
    assign Ra = (a & b);
    assign Ta = (b & ~c) | (a & b);
endmodule 

module test_module;
    reg a, b, c;
    integer cont;
    wire s_Da, s_Sa, s_Ra, s_Ta;

    SoP_FlipFlop_A MOD_A (s_Da, s_Sa, s_Ra, s_Ta, a, b, c);

    initial begin: main
        $display("R_0202 - Natan Franca Santa Rita - 902435");
        $display("m | a b c | Da Sa Ra Ta");
        $display("-----------------------");
        
        $monitor("%0d | %b %b %b |  %b  %b  %b  %b", 
        cont[2:0], a, b, c, s_Da, s_Sa, s_Ra, s_Ta);
        
           cont=0;  a=0; b=0; c=0; 
        #1 cont=1;  a=0; b=0; c=1;
        #1 cont=2;  a=0; b=1; c=0;
        #1 cont=3;  a=0; b=1; c=1;
        #1 cont=4;  a=1; b=0; c=0;
        #1 cont=5;  a=1; b=0; c=1;
        #1 cont=6;  a=1; b=1; c=0;
        #1 cont=7;  a=1; b=1; c=1;
    end
endmodule


// TESTE E RESULTADOS

/*
R_0202 - Natan Franca Santa Rita - 902435
m | a b c | Da Sa Ra Ta
-----------------------
0 | 0 0 0 |  0  0  0  0
1 | 0 0 1 |  0  0  0  0
2 | 0 1 0 |  1  1  0  1
3 | 0 1 1 |  0  0  0  0
4 | 1 0 0 |  1  0  0  0
5 | 1 0 1 |  1  0  0  0
6 | 1 1 0 |  0  0  1  1
7 | 1 1 1 |  0  0  1  1
*/