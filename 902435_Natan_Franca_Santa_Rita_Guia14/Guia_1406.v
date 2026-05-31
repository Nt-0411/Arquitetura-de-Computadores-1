// Natan Franca Santa Rita - 902435
// Guia_1406 - Registrador de deslocamento circular (ring) para a esquerda com 6 bits e carga inicial

module dff ( output q, output qnot,
             input d, input clk,
             input preset, input clear );
reg q, qnot;
always @( posedge clk )
begin
   if ( clear )      begin q <= 0; qnot <= 1; end
   else
     if ( preset ) begin q <= 1; qnot <= 0; end
     else
                   begin q <= d; qnot <= ~d; end
end
endmodule

module ring_counter_left_6bit (
    output q5, output q4, output q3, output q2, output q1, output q0,
    input in5, input in4, input in3, input in2, input in1, input in0,
    input load, input clk, input clr
);
    wire qn5, qn4, qn3, qn2, qn1, qn0;
    wire d5, d4, d3, d2, d1, d0;
    wire zero;

    assign zero = 0;

    assign d0 = load ? in0 : q5;
    assign d1 = load ? in1 : q0;
    assign d2 = load ? in2 : q1;
    assign d3 = load ? in3 : q2;
    assign d4 = load ? in4 : q3;
    assign d5 = load ? in5 : q4;

    dff dff0 ( q0, qn0, d0, clk, zero, clr );
    dff dff1 ( q1, qn1, d1, clk, zero, clr );
    dff dff2 ( q2, qn2, d2, clk, zero, clr );
    dff dff3 ( q3, qn3, d3, clk, zero, clr );
    dff dff4 ( q4, qn4, d4, clk, zero, clr );
    dff dff5 ( q5, qn5, d5, clk, zero, clr );
endmodule

module Guia_1406;
    wire q5, q4, q3, q2, q1, q0;
    reg in5, in4, in3, in2, in1, in0;
    reg load, clk, clr;

    ring_counter_left_6bit rc (
        q5, q4, q3, q2, q1, q0,
        in5, in4, in3, in2, in1, in0,
        load, clk, clr
    );

    initial begin
        clk = 0;
    end

    always #5 clk = ~clk;

    initial begin
        $display("Time | clr | load | In(5:0) | q5 q4 q3 q2 q1 q0");
        $monitor("%4d |  %b  |  %b   | %b%b%b%b%b%b  |  %b  %b  %b  %b  %b  %b", 
                 $time, clr, load, in5, in4, in3, in2, in1, in0, q5, q4, q3, q2, q1, q0);
        
        clr = 1; load = 0; in5 = 0; in4 = 0; in3 = 0; in2 = 0; in1 = 0; in0 = 0;
        #10 clr = 0;
        
        #10 load = 1; in5 = 1; in4 = 0; in3 = 1; in2 = 0; in1 = 0; in0 = 1;
        #10 load = 0; in5 = 0; in4 = 0; in3 = 0; in2 = 0; in1 = 0; in0 = 0;
        
        #80; 
        $finish;
    end
endmodule

/*TESTES E RESULTADOS 
Time | clr | load | In(5:0) | q5 q4 q3 q2 q1 q0
   0 |  1  |  0   | 000000  |  x  x  x  x  x  x
   5 |  1  |  0   | 000000  |  0  0  0  0  0  0
  10 |  0  |  0   | 000000  |  0  0  0  0  0  0
  20 |  0  |  1   | 101001  |  0  0  0  0  0  0
  25 |  0  |  1   | 101001  |  1  0  1  0  0  1
  30 |  0  |  0   | 000000  |  1  0  1  0  0  1
  35 |  0  |  0   | 000000  |  0  1  0  0  1  1
  45 |  0  |  0   | 000000  |  1  0  0  1  1  0
  55 |  0  |  0   | 000000  |  0  0  1  1  0  1
  65 |  0  |  0   | 000000  |  0  1  1  0  1  0
  75 |  0  |  0   | 000000  |  1  1  0  1  0  0
  85 |  0  |  0   | 000000  |  1  0  1  0  0  1
  95 |  0  |  0   | 000000  |  0  1  0  0  1  1
 105 |  0  |  0   | 000000  |  1  0  0  1  1  0
Guia_1406.v:73: $finish called at 110 (1s)
*/