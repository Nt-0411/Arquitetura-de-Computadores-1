// Natan Franca Santa Rita - 902435
// Guia_1103.v - FSM Reconhecedora de 1011 (Moore, com interseção)

`define found    1
`define notfound 0

module fsm_1011_moore (output reg y, input x, input clk, input reset);
    parameter start  = 3'b000;
    parameter id1    = 3'b001;
    parameter id10   = 3'b010;
    parameter id101  = 3'b011;
    parameter id1011 = 3'b100; 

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
                if (x) E2 = id1011;
                else   E2 = id10; 
            id1011:

                if (x) E2 = id1;  
                else   E2 = id10; 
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
        if (E1 == id1011)
            y = `found;
        else
            y = `notfound;
    end
endmodule



module Guia_1103_test;
    reg clk, reset, x;
    wire y;

    fsm_1011_moore fsm1 (y, x, clk, reset);

    initial begin
       $dumpfile("Guia_1103.vcd");
       $dumpvars(0, Guia_1103_test);

        $display("Time  X  Y (1011 Detectado)");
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
        #10 x = 1'b1; 
        #10 x = 1'b0;  
        #10 x = 1'b1; 
        #10 x = 1'b1;  
        #10 x = 1'b0; 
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
// Guia_1103.v

/*
Time  X  Y (1011 Detectado)
  10  0  0
  20  1  0
  30  0  0
  40  0  0
  50  1  0
  60  0  0
  70  1  0
  80  0  0
  90  1  0
 100  1  0
 110  0  1
 120  1  0
 130  1  0
 140  0  1
 150  0  0
 160  1  0
 170  1  0
 180  1  0
Guia_1103.v:90: $finish called at 185 (1s)
*/