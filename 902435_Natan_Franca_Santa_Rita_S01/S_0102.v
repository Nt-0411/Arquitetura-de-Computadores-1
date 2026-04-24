/*
  S_0102.v
  902435 - Natan Franca Santa Rita
*/

module f_questao_2 (output s, input x, input y);
    wire w1, w2, w3, w4, w5;
    
    not NOT_1 (w1, x);
    not NOT_2 (w2, y);
    
    and OR_1  (w3, x, w1); 
    or  OR_2  (w4, w2, y); 
    not NOT_3 (w5, w4);
    
    and AND_1 (s, w3, w5);
endmodule

module test_02;
    reg x;
    reg y;
    wire s;
    
    f_questao_2 M1 (s, x, y);
    
    initial begin
        $display("S_0102 - Natan Franca Santa Rita - 902435");
        $display("Modulo de teste: Questao 02 ");
        $display(" x y | s");
        
        $monitor(" %b %b | %b", x, y, s);
        
           x = 1'b0; y = 1'b0;
        #1 x = 1'b0; y = 1'b1;
        #1 x = 1'b1; y = 1'b0;
        #1 x = 1'b1; y = 1'b1;
        
        #1 $finish;
    end
endmodule

// TESTE E RESULTADO

/*
S_0102 - Natan Franca Santa Rita - 902435
Modulo de teste: Questao 02 
 x y | s
 0 0 | 0
 0 1 | 0
 1 0 | 0
 1 1 | 0
 */