// Natan Franca Santa Rita - 902435
// Guia_1105.v - FSM para sequência que COMEÇA com 010 ou 101

`define found    1
`define notfound 0

module fsm_start_010_101 (output reg y, input x, input clk, input reset);
    parameter start   = 3'b000; 
    parameter id_0    = 3'b001; 
    parameter id_1    = 3'b010; 
    parameter id_01   = 3'b011; 
    parameter id_10   = 3'b100; 
    parameter success = 3'b101;
    parameter fail    = 3'b110; 

    reg [2:0] E1; 
    reg [2:0] E2; 


    always @(x or E1) begin
        case (E1)
            start:
                if (x) E2 = id_1;    else E2 = id_0;
            id_0:
                if (x) E2 = id_01;   else E2 = fail;    
            id_1:
                if (x) E2 = fail;    else E2 = id_10;   
            id_01:
                if (x) E2 = fail;    else E2 = success; 
            id_10:
                if (x) E2 = success; else E2 = fail;    
            success:
                E2 = success; 
            fail:
                E2 = fail;   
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
        if (E1 == success)
            y = `found;
        else
            y = `notfound;
    end
endmodule

module Guia_1105_test;
    reg clk, reset, x;
    wire y;

    fsm_start_010_101 fsm1 (y, x, clk, reset);

    initial begin
       $dumpfile("Guia_1105.vcd");
       $dumpvars(0, Guia_1105_test);

        $display("Time  X  Y (Comeca com 010 ou 101)");
        clk   = 1'b1;
        reset = 1'b0; 
        x     = 1'b0;

        #5 reset = 1'b1; 

        #10 x = 1'b1; 
        #10 x = 1'b0; 
        #10 x = 1'b1; 
        #10 x = 1'b1; 

        #10 reset = 1'b0;
        #10 reset = 1'b1; x = 1'b0;
        #10 x = 1'b0; 
        #10 x = 1'b1; 
        #10 x = 1'b0; 

        #10 reset = 1'b0; 
        #10 reset = 1'b1; x = 1'b1; 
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
// Natan Franca Santa Rita - 902435
// Guia_1105.v

/*
Time  X  Y (Comeca com 010 ou 101)
  10  0  0
  20  1  0
  30  0  0
  40  1  1
  50  1  1
  60  1  0
  70  0  0
  80  0  0
  90  1  0
 100  0  0
 110  0  0
 120  1  0
 130  0  0
 140  1  0
 150  0  1
 160  0  1
 170  0  1
Guia_1105.v:90: $finish called at 175 (1s)
*/