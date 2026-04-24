/*
 S_0101.v
 902435 - Natan Franca Santa Rita
*/

//a'c + b.c + a.b.d'
module fabcd_sop_simp_algebra_mapa (
    output s,
    input a,
    input b, 
    input c,
    input d
); 


    wire not_a;
    wire not_d; 
    wire Nac;
    wire bc;
    wire abNd;

    not NOT1 (not_a, a);
    not NOT2 (not_d, d); 

    and AND1 (Nac, not_a, c);
    and AND2 (bc, b, c);
    and AND3 (abNd, a, b, not_d);

    or OR1 (s, Nac, bc, abNd);

endmodule 

//(A+C) . (A'+B) . (B'+C+D')
module fabcd_pos_simp_algebra(
    output s,
    input a,
    input b, 
    input c,
    input d
);

    wire not_a, not_b, not_d;
    wire or1, or2, or3;

    not NOT_A (not_a, a);
    not NOT_B (not_b, b);
    not NOT_D (not_d, d);
    

    or OR1 (or1, a, c);              
    or OR2 (or2, not_a, b);          
    or OR3 (or3, not_b, c, not_d);   

    and AND_FINAL (s, or1, or2, or3);

endmodule

//  (A + C)  .   (C+D')   .   (A'+B)
module fabcd_pos_simp_mapa (
    output s,
    input a,
    input b, 
    input c,
    input d
);

    wire not_a, not_d;
    wire or1, or2, or3;

    not NOT_A (not_a, a);
    not NOT_D (not_d, d);
    
    or OR1 (or1, a, c);       
    or OR2 (or2, not_a, b);   
    or OR3 (or3, c, not_d);  
    and AND_FINAL (s, or1, or2, or3);

endmodule

module fabcd_sop_nand (
    output s,
    input a, b, c, d
);

    wire not_a, not_d;
    wire nand1, nand2, nand3;

    nand NAND_NOT_A (not_a, a, a);
    nand NAND_NOT_D (not_d, d, d);

    nand NAND_T1 (nand1, not_a, c);          
    nand NAND_T2 (nand2, b, c);              
    nand NAND_T3 (nand3, a, b, not_d);       

    nand NAND_FINAL (s, nand1, nand2, nand3);

endmodule


module fabcd_pos_nor (
    output s,
    input a, b, c, d
);

    wire not_a, not_d;
    wire nor1, nor2, nor3;

    nor NOR_NOT_A (not_a, a, a);
    nor NOR_NOT_D (not_d, d, d);

    nor NOR_T1 (nor1, a, c);                 
    nor NOR_T2 (nor2, c, not_d);             
    nor NOR_T3 (nor3, not_a, b);            

    nor NOR_FINAL (s, nor1, nor2, nor3);

endmodule

module test_01;
    reg a;
    reg b;
    reg c;
    reg d;
    
    wire s_sop, s_posA, s_posM, s_nand, s_nor;
    fabcd_sop_simp_algebra_mapa M1 (s_sop, a, b, c, d);
    fabcd_pos_simp_algebra      M2 (s_posA, a, b, c, d);
    fabcd_pos_simp_mapa         M3 (s_posM, a, b, c, d);
    fabcd_sop_nand              M4 (s_nand, a, b, c, d);
    fabcd_pos_nor               M5 (s_nor, a, b, c, d);

    initial begin: main
     $display("S_0101 - Natan Franca Santa Rita- 902435");
     $display("Test module: Question 1");
     $display(" a b c d  |    SoP   | PoS_Alg | PoS_Mapa | NAND | NOR");

     $monitor(" %b %b %b %b  |    %b     |    %b    |    %b     |  %b   |  %b", 
                 a, b, c, d, s_sop, s_posA, s_posM, s_nand, s_nor);

   
           a = 1'b0; b = 1'b0; c = 1'b0; d = 1'b0;
        #1 a = 1'b0; b = 1'b0; c = 1'b0; d = 1'b1;
        #1 a = 1'b0; b = 1'b0; c = 1'b1; d = 1'b0;
        #1 a = 1'b0; b = 1'b0; c = 1'b1; d = 1'b1;
        
        #1 a = 1'b0; b = 1'b1; c = 1'b0; d = 1'b0;
        #1 a = 1'b0; b = 1'b1; c = 1'b0; d = 1'b1;
        #1 a = 1'b0; b = 1'b1; c = 1'b1; d = 1'b0;
        #1 a = 1'b0; b = 1'b1; c = 1'b1; d = 1'b1;
        
        #1 a = 1'b1; b = 1'b0; c = 1'b0; d = 1'b0;
        #1 a = 1'b1; b = 1'b0; c = 1'b0; d = 1'b1;
        #1 a = 1'b1; b = 1'b0; c = 1'b1; d = 1'b0;
        #1 a = 1'b1; b = 1'b0; c = 1'b1; d = 1'b1;
        
        #1 a = 1'b1; b = 1'b1; c = 1'b0; d = 1'b0;
        #1 a = 1'b1; b = 1'b1; c = 1'b0; d = 1'b1;
        #1 a = 1'b1; b = 1'b1; c = 1'b1; d = 1'b0;
        #1 a = 1'b1; b = 1'b1; c = 1'b1; d = 1'b1;

    end
endmodule


// TESTE E RESULTADO

/*
S_0101 - Natan Franca Santa Rita- 902435
Test module: Question 1
 a b c d  |    SoP   | PoS_Alg | PoS_Mapa | NAND | NOR
 0 0 0 0  |    0     |    0    |    0     |  0   |  0
 0 0 0 1  |    0     |    0    |    0     |  0   |  0
 0 0 1 0  |    1     |    1    |    1     |  1   |  1
 0 0 1 1  |    1     |    1    |    1     |  1   |  1
 0 1 0 0  |    0     |    0    |    0     |  0   |  0
 0 1 0 1  |    0     |    0    |    0     |  0   |  0
 0 1 1 0  |    1     |    1    |    1     |  1   |  1
 0 1 1 1  |    1     |    1    |    1     |  1   |  1
 1 0 0 0  |    0     |    0    |    0     |  0   |  0
 1 0 0 1  |    0     |    0    |    0     |  0   |  0
 1 0 1 0  |    0     |    0    |    0     |  0   |  0
 1 0 1 1  |    0     |    0    |    0     |  0   |  0
 1 1 0 0  |    1     |    1    |    1     |  1   |  1
 1 1 0 1  |    0     |    0    |    0     |  0   |  0
 1 1 1 0  |    1     |    1    |    1     |  1   |  1
 1 1 1 1  |    1     |    1    |    1     |  1   |  1
*/