/*
  S_0103.v
  902435 - Natan Franca Santa Rita
*/


module mux2x1 (
    output out, 
    input x, 
    input y, 
    input sel
);
    wire not_sel, w1, w2;
    
    not NOT_SEL (not_sel, sel);
    
    and AND_1 (w1, x, not_sel); 
    and AND_2 (w2, y, sel);     
    
    or  OR_FINAL (out, w1, w2);
endmodule




module f_questao_3 (
    output s, 
    input a, 
    input b, 
    input c
);
    wire not_a, not_b, not_c;
    wire mux1, mux2;

    not NOT_A (not_a, a);
    not NOT_B (not_b, b);
    not NOT_C (not_c, c);

    mux2x1 M1 (mux1, a, b, c);

    mux2x1 M2 (mux2, not_b, not_a, c);

    mux2x1 M3 (s, mux1, mux2, not_c);

endmodule



module test_03;
    reg a, b, c;
    wire s;

    f_questao_3 M_TESTE (s, a, b, c);

    initial begin
        $display("S_0103 - Natan Franca Santa Rita - 902435");
        $display("Modulo de teste: Questao 03");
        $display(" a b c | s");
        
        $monitor(" %b %b %b | %b", a, b, c, s);

           a = 1'b0; b = 1'b0; c = 1'b0;
        #1 a = 1'b0; b = 1'b0; c = 1'b1;
        #1 a = 1'b0; b = 1'b1; c = 1'b0;
        #1 a = 1'b0; b = 1'b1; c = 1'b1;
        
        #1 a = 1'b1; b = 1'b0; c = 1'b0;
        #1 a = 1'b1; b = 1'b0; c = 1'b1;
        #1 a = 1'b1; b = 1'b1; c = 1'b0;
        #1 a = 1'b1; b = 1'b1; c = 1'b1;

    end
endmodule

// TESTE E RESULTADO

/*
Modulo de teste: Questao 03
 a b c | s
 0 0 0 | 1
 0 0 1 | 0
 0 1 0 | 0
 0 1 1 | 1
 1 0 0 | 1
 1 0 1 | 0
 1 1 0 | 0
 1 1 1 | 1
*/