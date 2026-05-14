/*
 R_0101.v
 902435 - Natan Franca Santa Rita
*/


module SoP_canonica (output s, input a, b, c, d);
    assign s = (~a & ~b & c & d) | (~a & b & ~c & ~d) |
               (~a & b & c & ~d) | (~a & b & c & d)   |
               (a & ~b & ~c & d) | (a & ~b & c & d)   |
               (a & b & ~c & ~d);
endmodule 

module PoS_canonica (output s, input a, b, c, d);
    assign s = (a|b|c|d) & (a|b|c|~d) & (a|b|~c|d) & (a|~b|c|~d) & 
               (~a|b|c|d) & (~a|b|~c|d) & (~a|~b|c|~d) & (~a|~b|~c|d) & (~a|~b|~c|~d);
endmodule 


module SoP_simplificada (output s, input a, b, c, d);
    assign s = (b & ~c & ~d) | (~a & b & c) | (a & ~b & d) | (~b & c & d);
endmodule 

module PoS_simplificada (output s, input a, b, c, d);
    assign s = (b|d) & (a|c|~d) & (~a|~b|~d) & (~a|~b|~c);
endmodule 


module SoP_NAND (output s, input a, b, c, d);

    wire na, nb, nc, nd;

    wire p1, p1_inv, p2, p2_inv, p3, p3_inv, p4, p4_inv;

    wire t1, t2, t3, t4;

    wire outA, outB, outA_inv, outB_inv;

    nand (na, a, a);
    nand (nb, b, b);
    nand (nc, c, c);
    nand (nd, d, d);

    nand (p1, nc, nd);
    nand (p1_inv, p1, p1);
    nand (t1, b, p1_inv);
    
    nand (p2, b, c);
    nand (p2_inv, p2, p2);
    nand (t2, na, p2_inv); 

    nand (p3, nb, d);
    nand (p3_inv, p3, p3);
    nand (t3, a, p3_inv); 

    nand (p4, c, d);
    nand (p4_inv, p4, p4);
    nand (t4, nb, p4_inv); 

    nand (outA, t1, t2);
    nand (outB, t3, t4);
    nand (outA_inv, outA, outA);
    nand (outB_inv, outB, outB);
    nand (s, outA_inv, outB_inv);
endmodule 


module PoS_NOR (output s, input a, b, c, d);

    wire na, nb, nc, nd;

    wire w2, w2_inv, w3, w3_inv;

    wire t1, t2, t3, t4;

    wire partA, partB, partA_inv, partB_inv;

    nor (na, a, a);
    nor (nb, b, b);
    nor (nc, c, c);
    nor (nd, d, d);

    nor (t1, b, d);       
    
    nor (w2, a, c);
    nor (w2_inv, w2, w2);
    nor (t2, w2_inv, nd); 

    nor (w3, na, nb);
    nor (w3_inv, w3, w3);
    nor (t3, w3_inv, nd); 


    nor (t4, w3_inv, nc); 

    nor (partA, t1, t2);
    nor (partB, t3, t4);
    nor (partA_inv, partA, partA);
    nor (partB_inv, partB, partB);
    nor (s, partA_inv, partB_inv);
endmodule


module test_module;
    reg a, b, c, d;
    integer cont;
    wire s_sop_c, s_pos_c, s_sop_s, s_pos_s, s_nand, s_nor;

    SoP_canonica     MOD_A (s_sop_c, a, b, c, d);
    PoS_canonica     MOD_B (s_pos_c, a, b, c, d);
    SoP_simplificada MOD_C (s_sop_s, a, b, c, d);
    PoS_simplificada MOD_D (s_pos_s, a, b, c, d);
    SoP_NAND         MOD_E (s_nand,  a, b, c, d);
    PoS_NOR          MOD_F (s_nor,   a, b, c, d);

    initial begin: main
        $display("R_0101 - Natan Franca Santa Rita - 902435");
        $display("m | a b c d | SoPc PoSc SoPs PoPs NAND  NOR");
        $display("-------------------------------------------");
        
        $monitor("%0h | %b %b %b %b |  %b    %b    %b    %b    %b    %b", 
        cont[3:0], a, b, c, d, s_sop_c, s_pos_c, s_sop_s, s_pos_s, s_nand, s_nor);
        

           cont=0;  a=0; b=0; c=0; d=0; 
        #1 cont=1;  a=0; b=0; c=0; d=1;
        #1 cont=2;  a=0; b=0; c=1; d=0;
        #1 cont=3;  a=0; b=0; c=1; d=1;
        #1 cont=4;  a=0; b=1; c=0; d=0;
        #1 cont=5;  a=0; b=1; c=0; d=1;
        #1 cont=6;  a=0; b=1; c=1; d=0;
        #1 cont=7;  a=0; b=1; c=1; d=1;
        #1 cont=8;  a=1; b=0; c=0; d=0;
        #1 cont=9;  a=1; b=0; c=0; d=1;
        #1 cont=10; a=1; b=0; c=1; d=0;
        #1 cont=11; a=1; b=0; c=1; d=1;
        #1 cont=12; a=1; b=1; c=0; d=0;
        #1 cont=13; a=1; b=1; c=0; d=1;
        #1 cont=14; a=1; b=1; c=1; d=0;
        #1 cont=15; a=1; b=1; c=1; d=1;
    end
endmodule


// TESTE E RESULTADOS

/*
R_0101 - Natan Franca Santa Rita - 902435
m | a b c d | SoPc PoSc SoPs PoPs NAND  NOR
-------------------------------------------
0 | 0 0 0 0 |  0    0    0    0    0    0
1 | 0 0 0 1 |  0    0    0    1    0    0
2 | 0 0 1 0 |  0    0    0    0    0    0
3 | 0 0 1 1 |  1    1    1    0    1    1
4 | 0 1 0 0 |  1    1    1    1    1    1
5 | 0 1 0 1 |  0    0    0    0    0    0
6 | 0 1 1 0 |  1    1    1    1    1    1
7 | 0 1 1 1 |  1    1    1    1    1    1
8 | 1 0 0 0 |  0    0    0    0    0    0
9 | 1 0 0 1 |  1    1    1    0    1    1
a | 1 0 1 0 |  0    0    0    0    0    0
b | 1 0 1 1 |  1    1    1    1    1    1
c | 1 1 0 0 |  1    1    1    1    1    1
d | 1 1 0 1 |  0    0    0    0    0    0
e | 1 1 1 0 |  0    0    0    1    0    0
f | 1 1 1 1 |  0    0    0    0    0    0
*/