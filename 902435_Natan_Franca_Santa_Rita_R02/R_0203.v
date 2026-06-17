/*
 R_0203.v
 902435 - Natan Franca Santa Rita
*/

module SoP_FlipFlop_B (output Db, output Sb, output Rb, output Tb, input a, input b, input c);
    assign Db = (a & c) | (~b & c);
    assign Sb = (~b & c);
    assign Rb = (~c) | (~a & b);
    assign Tb = (~b & c) | (b & ~c) | (~a & c);
endmodule 

module test_module;
    reg a, b, c;
    integer cont;
    wire s_Db, s_Sb, s_Rb, s_Tb;

    SoP_FlipFlop_B MOD_B (s_Db, s_Sb, s_Rb, s_Tb, a, b, c);

    initial begin: main
        $display("R_0203 - Natan Franca Santa Rita - 902435");
        $display("m | a b c | Db Sb Rb Tb");
        $display("-----------------------");
        
        $monitor("%0d | %b %b %b |  %b  %b  %b  %b", 
        cont[2:0], a, b, c, s_Db, s_Sb, s_Rb, s_Tb);
        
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
R_0203 - Natan Franca Santa Rita - 902435
m | a b c | Db Sb Rb Tb
-----------------------
0 | 0 0 0 |  0  0  1  0
1 | 0 0 1 |  1  1  0  1
2 | 0 1 0 |  0  0  1  1
3 | 0 1 1 |  0  0  1  1
4 | 1 0 0 |  0  0  1  0
5 | 1 0 1 |  1  1  0  1
6 | 1 1 0 |  0  0  1  1
7 | 1 1 1 |  1  0  0  0
*/