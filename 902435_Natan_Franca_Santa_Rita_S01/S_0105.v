/*
  S_0105.v
  902435 - Natan Franca Santa Rita
*/

module f_questao_5 (
    output s,
    input a,
    input b
);
    wire not_a, not_b;
    wire out_xnor, out_nor;

    not NOT_A (not_a, a);
    not NOT_B (not_b, b);

    xnor XNOR_1 (out_xnor, a, b);
    nor  NOR_1  (out_nor, not_a, not_b);

    nand NAND_FINAL (s, out_xnor, out_nor);

endmodule

module test_05;
    reg a, b;
    wire s;

    f_questao_5 M_TESTE (s, a, b);

    initial begin
        $display("S_0105 - Natan Franca Santa Rita - 902435");
        $display("Modulo de teste: Questao 05");
        $display(" a b | s");
        
        $monitor(" %b %b | %b", a, b, s);

           a = 1'b0; b = 1'b0;
        #1 a = 1'b0; b = 1'b1;
        #1 a = 1'b1; b = 1'b0;
        #1 a = 1'b1; b = 1'b1;

    end
endmodule

// TESTE E RESULTADO
/*
S_0105 - Natan Franca Santa Rita - 902435
Modulo de teste: Questao 05
 a b | s
 0 0 | 1
 0 1 | 1
 1 0 | 1
 1 1 | 0
*/