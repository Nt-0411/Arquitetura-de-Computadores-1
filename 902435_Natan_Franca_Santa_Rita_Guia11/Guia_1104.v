// Natan Franca Santa Rita - 902435
// Guia_1104.v - FSM Reconhecedora de sequência terminada em 111 

`define found    1
`define notfound 0

module fsm_x111 (output reg y, input x, input clk, input reset);
    parameter start = 2'b00; 
    parameter id1   = 2'b01; 
    parameter id11  = 2'b10; 
    parameter id111 = 2'b11; 

    reg [1:0] E1; 
    reg [1:0] E2; 

 
    always @(x or E1) begin
        case (E1)
            start:
                if (x) E2 = id1;
                else   E2 = start;
            id1:
                if (x) E2 = id11;
                else   E2 = start;
            id11:
                if (x) E2 = id111;
                else   E2 = start;
            id111:

                if (x) E2 = id111; 
                else   E2 = start;
            default:
                E2 = 2'bxx;
        endcase
    end

    always @(posedge clk or negedge reset) begin
        if (reset)
            E1 <= E2;
        else
            E1 <= start;
    end

    always @(E1) begin
        if (E1 == id111)
            y = `found;
        else
            y = `notfound;
    end
endmodule



module Guia_1104_test;
    reg clk, reset, x;
    wire y;

    fsm_x111 fsm1 (y, x, clk, reset);

    initial begin
        $dumpfile("Guia_1104.vcd");
       $dumpvars(0, Guia_1104_test);

        $display("Time  X  Y (x111 Detectado)");
        clk   = 1'b1;
        reset = 1'b0; 
        x     = 1'b0;

        #5 reset = 1'b1;
  
        #10 x = 1'b0; 
        #10 x = 1'b1; 
        #10 x = 1'b1; 
        #10 x = 1'b1; 
        #10 x = 1'b1; 
        #10 x = 1'b0;
        #10 x = 1'b1; 
        #10 x = 1'b1; 
        #10 x = 1'b1; 
        
        #30 $finish;
    end

    always #5 clk = ~clk;

    always @(posedge clk) begin
        $display("%4d  %b  %b", $time, x, y);
    end
endmodule


// Teste e Resultados
// Natan Franca Santa Rita - 902435
// Guia_1104.v

/*
Time  X  Y (x111 Detectado)
  10  0  0
  20  0  0
  30  1  0
  40  1  0
  50  1  0
  60  1  1
  70  0  1
  80  1  0
  90  1  0
 100  1  0
 110  1  1
 120  1  1
Guia_1104.v:81: $finish called at 125 (1s)
*/