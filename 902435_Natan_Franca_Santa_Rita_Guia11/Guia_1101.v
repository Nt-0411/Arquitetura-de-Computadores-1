// Natan Franca Santa Rita - 902435
// Guia_1101.v - FSM Reconhecedora de 1010

`define found    1
`define notfound 0

module fsm_1010 (output reg y, input x, input clk, input reset);
    parameter start  = 3'b000;
    parameter id1    = 3'b001;
    parameter id10   = 3'b010;
    parameter id101  = 3'b011;
    parameter id1010 = 3'b100; 

    reg [2:0] E1; 
    reg [2:0] E2; 

    always @(x or E1) begin
        case (E1)
            start:
                if (x) E2 = id1;
                else   E2 = start;
            id1:
                if (x) E2 = id1;
                else   E2 = id10;
            id10:
                if (x) E2 = id101;
                else   E2 = start;
            id101:
                if (x) E2 = id1;
                else   E2 = id1010; 
            id1010:
                E2 = id1010;       
            default:
                E2 = 3'bxxx;
        endcase
    end

    always @(posedge clk or negedge reset) begin
        if (reset)
            E1 <= E2;
        else
            E1 <= start; 
    end

    always @(E1) begin
        if (E1 == id1010)
            y = `found;
        else
            y = `notfound;
    end
endmodule


module Guia_1101_test;
    reg clk, reset, x;
    wire y;

    fsm_1010 fsm1 (y, x, clk, reset);

    initial begin
       // $dumpfile("Guia_1101.vcd");
       // $dumpvars(0, Guia_1101_test);

        $display("Time  X  Y (1010 Detectado)");
        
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
        
        #30 $finish;
    end

    always #5 clk = ~clk;

    always @(posedge clk) begin
        $display("%4d  %b  %b", $time, x, y);
    end
endmodule


// Teste e Resultados
// Natan Franca Santa - 902435
// Guia_1101.v

/*
VCD info: dumpfile Guia_1101.vcd opened for output.
Time  X  Y (1010 Detectado)
  10  0  0
  20  1  0
  30  0  0
  40  0  0
  50  1  0
  60  0  0
  70  1  0
  80  0  0
  90  1  1
 100  0  1
 110  0  1
 120  0  1
Guia_1101.v:82: $finish called at 125 (1s)
*/