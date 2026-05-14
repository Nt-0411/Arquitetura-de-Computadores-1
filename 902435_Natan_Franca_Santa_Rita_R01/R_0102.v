/*
 R_0101.v
 902435 - Natan Franca Santa Rita
*/


module mod_A (output s, input a, b, c);
    wire w1, w2;
    
    and AND_1 (s, a, w1);
    not NOT_1 (w2, c);
    or  OR__1 (w1, w2, b);
endmodule

module mod_B_NAND (output s, input a, b, c);
    wire not_c;
    wire nand_ab, nand_ac;

    nand (not_c, c, c);
    nand (nand_ab, a, b);
    nand (nand_ac, a, not_c);
    nand (s, nand_ab, nand_ac);
endmodule

module mod_C_PoS (output s, input a, b, c);
    assign s = a & (b | ~c);
endmodule

module mux ( output s, input a, input b, input select );
    wire not_select;
    wire sa;
    wire sb;
    
    not NOT1 ( not_select, select );
    and AND1 ( sa, a, not_select );
    and AND2 ( sb, b, select );
    or  OR1  ( s , sa, sb );
endmodule 

module mod_D_MUX (output s, input a, input b, input c);
    wire not_a, not_b, not_c;
    wire w1, w2;
    wire w3, w4;

    not (not_a, a);
    not (not_b, b);
    not (not_c, c);

    mux MUX_INNER_L (w1, 1'b0, a, b);
    mux MUX_LEFT    (w2, 1'b0, w1, c);

    mux MUX_INNER_R (w3, 1'b0, not_a, not_b);
    mux MUX_SEL     (w4, 1'b0, w3, not_c);

    mux MUX_FINAL   (s, w2, 1'b1, w4);
endmodule

module test_module;
    reg a, b, c;
    integer cont;
    wire out_a, out_b, out_c, out_d;

    mod_A       MOD_A (out_a, a, b, c);
    mod_B_NAND  MOD_B (out_b, a, b, c);
    mod_C_PoS   MOD_C (out_c, a, b, c);
    mod_D_MUX   MOD_D (out_d, a, b, c);

    initial begin
        $display("R_0102 - Natan Franca Santa Rita - 902435");
        $display("m | a b c |  A  B  C  D(MUX)");
        $display("----------------------------");
        
        $monitor("%0d | %b %b %b |  %b  %b  %b  %b", 
        cont[2:0], a, b, c, out_a, out_b, out_c, out_d);
        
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

//TESTE E RESULTADOS

/*
R_0102 - Natan Franca Santa Rita - 902435
m | a b c |  A  B  C  D(MUX)
----------------------------
0 | 0 0 0 |  0  0  0  1
1 | 0 0 1 |  0  0  0  0
2 | 0 1 0 |  0  0  0  0
3 | 0 1 1 |  0  0  0  0
4 | 1 0 0 |  1  1  1  0
5 | 1 0 1 |  0  0  0  0
6 | 1 1 0 |  1  1  1  0
7 | 1 1 1 |  1  1  1  1
*/