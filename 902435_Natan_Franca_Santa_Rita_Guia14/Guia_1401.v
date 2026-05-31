// Natan Franca Santa Rita - 902435
// Guia_1401 - Registrador de deslocamento para a esquerda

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

module shift_register_left (
    output q4, output q3, output q2, output q1, output q0,
    input data_in, input load, input clk, input clr
);
    wire qn4, qn3, qn2, qn1, qn0;
    wire zero;
    
    assign zero = 0;

    dff dff0 ( q0, qn0, data_in, clk, load, clr );
    dff dff1 ( q1, qn1, q0, clk, zero, clr );
    dff dff2 ( q2, qn2, q1, clk, zero, clr );
    dff dff3 ( q3, qn3, q2, clk, zero, clr );
    dff dff4 ( q4, qn4, q3, clk, zero, clr );
endmodule

module Guia_1401;
    wire q4, q3, q2, q1, q0;
    reg data_in, load, clk, clr;

    shift_register_left sr (q4, q3, q2, q1, q0, data_in, load, clk, clr);

    initial begin
        clk = 0;
    end

    always #5 clk = ~clk;

    initial begin
        $display("Time | clr | load | data_in | q4 q3 q2 q1 q0");
        $monitor("%4d |  %b  |  %b   |    %b    |  %b  %b  %b  %b  %b", $time, clr, load, data_in, q4, q3, q2, q1, q0);
        
        clr = 1; load = 0; data_in = 0;
        #10 clr = 0;
        #10 data_in = 1; load = 1;
        #10 load = 0; data_in = 0;
        #10 data_in = 1;
        #10 data_in = 0;
        #10;
        #10;
        $finish;
    end
endmodule

/*TESTES E RESULTADOS 
Time | clr | load | data_in | q4 q3 q2 q1 q0
   0 |  1  |  0   |    0    |  x  x  x  x  x
   5 |  1  |  0   |    0    |  0  0  0  0  0
  10 |  0  |  0   |    0    |  0  0  0  0  0
  20 |  0  |  1   |    1    |  0  0  0  0  0
  25 |  0  |  1   |    1    |  0  0  0  0  1
  30 |  0  |  0   |    0    |  0  0  0  0  1
  35 |  0  |  0   |    0    |  0  0  0  1  0
  40 |  0  |  0   |    1    |  0  0  0  1  0
  45 |  0  |  0   |    1    |  0  0  1  0  1
  50 |  0  |  0   |    0    |  0  0  1  0  1
  55 |  0  |  0   |    0    |  0  1  0  1  0
  65 |  0  |  0   |    0    |  1  0  1  0  0
*/