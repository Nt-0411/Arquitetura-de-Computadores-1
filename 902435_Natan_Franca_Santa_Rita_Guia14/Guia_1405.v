// Natan Franca Santa Rita - 902435
// Guia_1405 - Conversor Paralelo-Série (5 bits)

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

module parallel_to_serial (
    output q4, output q3, output q2, output q1, output q0,
    input in4, input in3, input in2, input in1, input in0,
    input load, input clk, input clr
);
    wire pr4, pr3, pr2, pr1, pr0;
    wire zero;
    wire qn4, qn3, qn2, qn1, qn0;

    assign zero = 0;
    
    assign pr4 = load & in4;
    assign pr3 = load & in3;
    assign pr2 = load & in2;
    assign pr1 = load & in1;
    assign pr0 = load & in0;

    dff dff4 ( q4, qn4, zero, clk, pr4, clr );
    dff dff3 ( q3, qn3, q4,  clk, pr3, clr );
    dff dff2 ( q2, qn2, q3,  clk, pr2, clr );
    dff dff1 ( q1, qn1, q2,  clk, pr1, clr );
    dff dff0 ( q0, qn0, q1,  clk, pr0, clr );
endmodule

module Guia_1405;
    wire q4, q3, q2, q1, q0;
    reg in4, in3, in2, in1, in0;
    reg load, clk, clr;

    parallel_to_serial pts (
        q4, q3, q2, q1, q0,
        in4, in3, in2, in1, in0,
        load, clk, clr
    );

    initial begin
        clk = 0;
    end

    always #5 clk = ~clk;

    initial begin
        $display("Time | clr | load | In(4:0) | q4 q3 q2 q1 q0");
        $monitor("%4d |  %b  |  %b   |  %b%b%b%b%b  |  %b  %b  %b  %b  %b", 
                 $time, clr, load, in4, in3, in2, in1, in0, q4, q3, q2, q1, q0);
        
        clr = 1; load = 0; in4 = 0; in3 = 0; in2 = 0; in1 = 0; in0 = 0;
        #10 clr = 0;
        
        #10 load = 1; in4 = 1; in3 = 0; in2 = 1; in1 = 0; in0 = 0;
        #10 load = 0; in4 = 0; in3 = 0; in2 = 0; in1 = 0; in0 = 0;
        
        #60; 
        $finish;
    end
endmodule

/*TESTES E RESULTADOS 
Time | clr | load | In(4:0) | q4 q3 q2 q1 q0
   0 |  1  |  0   |  00000  |  x  x  x  x  x
   5 |  1  |  0   |  00000  |  0  0  0  0  0
  10 |  0  |  0   |  00000  |  0  0  0  0  0
  20 |  0  |  1   |  10100  |  0  0  0  0  0
  25 |  0  |  1   |  10100  |  1  0  1  0  0
  30 |  0  |  0   |  00000  |  1  0  1  0  0
  35 |  0  |  0   |  00000  |  0  1  0  1  0
  45 |  0  |  0   |  00000  |  0  0  1  0  1
  55 |  0  |  0   |  00000  |  0  0  0  1  0
  65 |  0  |  0   |  00000  |  0  0  0  0  1
  75 |  0  |  0   |  00000  |  0  0  0  0  0
Guia_1405.v:71: $finish called at 90 (1s)
*/