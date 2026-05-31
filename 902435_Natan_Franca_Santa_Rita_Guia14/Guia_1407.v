// Natan Franca Santa Rita - 902435
// Guia_1407 - Registrador de deslocamento circular em anel torcido para a direita com 6 bits e carga inicial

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

module twisted_ring_right_6bit (
    output q5, output q4, output q3, output q2, output q1, output q0,
    input in5, input in4, input in3, input in2, input in1, input in0,
    input load, input clk, input clr
);
    wire qn5, qn4, qn3, qn2, qn1, qn0;
    wire d5, d4, d3, d2, d1, d0;
    wire zero;

    assign zero = 0;

    assign d5 = load ? in5 : qn0;
    assign d4 = load ? in4 : q5;
    assign d3 = load ? in3 : q4;
    assign d2 = load ? in2 : q3;
    assign d1 = load ? in1 : q2;
    assign d0 = load ? in0 : q1;

    dff dff5 ( q5, qn5, d5, clk, zero, clr );
    dff dff4 ( q4, qn4, d4, clk, zero, clr );
    dff dff3 ( q3, qn3, d3, clk, zero, clr );
    dff dff2 ( q2, qn2, d2, clk, zero, clr );
    dff dff1 ( q1, qn1, d1, clk, zero, clr );
    dff dff0 ( q0, qn0, d0, clk, zero, clr );
endmodule

module Guia_1407;
    wire q5, q4, q3, q2, q1, q0;
    reg in5, in4, in3, in2, in1, in0;
    reg load, clk, clr;

    twisted_ring_right_6bit tr (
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
        
        #10 load = 1; 
        #10 load = 0; 
        
        #140; 
        $finish;
    end
endmodule

/*TESTES E RESULTADOS 
Time | clr | load | In(5:0) | q5 q4 q3 q2 q1 q0
   0 |  1  |  0   | 000000  |  x  x  x  x  x  x
   5 |  1  |  0   | 000000  |  0  0  0  0  0  0
  10 |  0  |  0   | 000000  |  0  0  0  0  0  0
  15 |  0  |  0   | 000000  |  1  0  0  0  0  0
  20 |  0  |  1   | 000000  |  1  0  0  0  0  0
  25 |  0  |  1   | 000000  |  0  0  0  0  0  0
  30 |  0  |  0   | 000000  |  0  0  0  0  0  0
  35 |  0  |  0   | 000000  |  1  0  0  0  0  0
  45 |  0  |  0   | 000000  |  1  1  0  0  0  0
  55 |  0  |  0   | 000000  |  1  1  1  0  0  0
  65 |  0  |  0   | 000000  |  1  1  1  1  0  0
  75 |  0  |  0   | 000000  |  1  1  1  1  1  0
  85 |  0  |  0   | 000000  |  1  1  1  1  1  1
  95 |  0  |  0   | 000000  |  0  1  1  1  1  1
 105 |  0  |  0   | 000000  |  0  0  1  1  1  1
 115 |  0  |  0   | 000000  |  0  0  0  1  1  1
 125 |  0  |  0   | 000000  |  0  0  0  0  1  1
 135 |  0  |  0   | 000000  |  0  0  0  0  0  1
 145 |  0  |  0   | 000000  |  0  0  0  0  0  0
 155 |  0  |  0   | 000000  |  1  0  0  0  0  0
 165 |  0  |  0   | 000000  |  1  1  0  0  0  0
Guia_1407.v:73: $finish called at 170 (1s)
*/