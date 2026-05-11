// Natan Franca Santa Rita - 902435
// Guia_1102.v - FSM Reconhecedora de 1001 (sem interseção)

`define found    1
`define notfound 0

module fsm_1001_mealy (output reg y, input x, input clk, input reset);
    parameter start = 2'b00;
    parameter id1   = 2'b01;
    parameter id10  = 2'b10;
    parameter id100 = 2'b11; 

    reg [1:0] E1; 
    reg [1:0] E2;

    always @(x or E1) begin
        y = `notfound; 
        case (E1)
            start:
                if (x) E2 = id1;
                else   E2 = start;
            id1:
                if (x) E2 = id1;
                else   E2 = id10;
            id10:
                if (x) E2 = id1;
                else   E2 = id100;
            id100:
                if (x) begin
                    y  = `found; 
                    E2 = start;  
                end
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
endmodule


module Guia_1102_test;
    reg clk, reset, x;
    wire y;

    fsm_1001_mealy fsm1 (y, x, clk, reset);

    initial begin
       $dumpfile("Guia_1102.vcd");
       $dumpvars(0, Guia_1102_test);

        $display("Time  X  Y (1001 Detectado)");
        clk   = 1'b1;
        reset = 1'b0; 
        x     = 1'b0;

        #5 reset = 1'b1;
        
        #10 x = 1'b1; 
        #10 x = 1'b0; 
        #10 x = 1'b0; 
        #10 x = 1'b1;  
        #10 x = 1'b0; 
        #10 x = 1'b1; 
        #10 x = 1'b0; 
        #10 x = 1'b1; 
        #10 x = 1'b0; 
        #10 x = 1'b1; 
        #10 x = 1'b0; 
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
// Guia_1102.v

/*
Time  X  Y (1001 Detectado)
  10  0  0
  20  1  0
  30  0  0
  40  0  0
  50  1  1
  60  0  0
  70  1  0
  80  0  0
  90  1  0
 100  0  0
 110  1  0
 120  0  0
 130  1  0
Guia_1102.v:78: $finish called at 155 (1s)
*/