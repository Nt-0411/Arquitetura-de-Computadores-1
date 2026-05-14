/*
 R_0101.v
 902435 - Natan Franca Santa Rita
*/

module mod_Q03 (output s, input a, b, c);
    wire not_a, not_b;
    wire w1, w2, w3;

    nand (not_a, a, a);
    nand (not_b, b, b);

    nand (w1, not_a, c);
    nand (w2, not_a, b);
    nand (w3, not_b, c);

    nand (s, w1, w2, w3);
endmodule

module test_module;
    reg a, b, c;
    integer cont;
    wire out_s;

    mod_Q03 MOD_03 (out_s, a, b, c);

    initial begin
        $display("R_0103 - Natan Franca Santa Rita - 902435");
        $display("m | a b c |  S");
        $display("----------------");
        
        $monitor("%0d | %b %b %b |  %b", cont[2:0], a, b, c, out_s);
        
        cont=0; a=0; b=0; c=0;
        #1 cont=1; a=0; b=0; c=1;
        #1 cont=2; a=0; b=1; c=0;
        #1 cont=3; a=0; b=1; c=1;
        #1 cont=4; a=1; b=0; c=0;
        #1 cont=5; a=1; b=0; c=1;
        #1 cont=6; a=1; b=1; c=0;
        #1 cont=7; a=1; b=1; c=1;
    end
endmodule


// TESTE E RESULTADOS

/*
R_0103 - Natan Franca Santa Rita - 902435
m | a b c |  S
----------------
0 | 0 0 0 |  0
1 | 0 0 1 |  1
2 | 0 1 0 |  1
3 | 0 1 1 |  1
4 | 1 0 0 |  0
5 | 1 0 1 |  1
6 | 1 1 0 |  0
7 | 1 1 1 |  0
*/