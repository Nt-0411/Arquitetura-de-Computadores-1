// Natan Franca Santa Rita - 902435
// Guia_1305 - Contador Sincrono Modulo 7

module tff ( output q, output qnot,
             input t, input clk,
             input preset, input clear );

reg q, qnot;

always @( posedge clk or
          posedge preset or
          posedge clear )
begin
    if ( clear )      begin q <= 0; qnot <= 1; end
    else
    if ( preset )     begin q <= 1; qnot <= 0; end
    else
    if ( t )          begin q <= ~q; qnot <= ~qnot; end
end

endmodule

module contador_sincrono_modulo_7 ( output [2:0] q, input clk, input clr );

wire [2:0] qnot;
wire t0, t1, t2;
wire and1_out, or2_out;

nand nand1 (t0, q[2], q[1]);

and and1 (and1_out, q[2], q[1]);
or  or1  (t1, and1_out, q[0]);

or  or2  (or2_out, q[0], q[2]);
and and2 (t2, or2_out, q[1]);

tff ff0 (q[0], qnot[0], t0, clk, 1'b0, clr);
tff ff1 (q[1], qnot[1], t1, clk, 1'b0, clr);
tff ff2 (q[2], qnot[2], t2, clk, 1'b0, clr);

endmodule

module Guia_1305;

reg clk, clr;
wire [2:0] q;

contador_sincrono_modulo_7 counter (q, clk, clr);

initial begin
    clk = 0;
    clr = 1;
    #10 clr = 0;
end

always #5 clk = ~clk;

initial begin
    $display("Natan Franca Santa Rita - 902435");
    $display("Guia_1305 - Contador Sincrono Modulo 7");
    $display("Time | CLR | CLK | Contagem");
    $monitor("%4d |  %b  |  %b  |      %b (%2d)", $time, clr, clk, q, q);
    #95 $finish;
end

endmodule

/*
TESTES E RESULTADOS 
Natan Franca Santa Rita - 902435
Guia_1305 - Contador Sincrono Modulo 7
Time | CLR | CLK | Contagem
   0 |  1  |  0  |      000 ( 0)
   5 |  1  |  1  |      000 ( 0)
  10 |  0  |  0  |      000 ( 0)
  15 |  0  |  1  |      001 ( 1)
  20 |  0  |  0  |      001 ( 1)
  25 |  0  |  1  |      010 ( 2)
  30 |  0  |  0  |      010 ( 2)
  35 |  0  |  1  |      011 ( 3)
  40 |  0  |  0  |      011 ( 3)
  45 |  0  |  1  |      100 ( 4)
  50 |  0  |  0  |      100 ( 4)
  55 |  0  |  1  |      101 ( 5)
  60 |  0  |  0  |      101 ( 5)
  65 |  0  |  1  |      110 ( 6)
  70 |  0  |  0  |      110 ( 6)
  75 |  0  |  1  |      000 ( 0)
  80 |  0  |  0  |      000 ( 0)
  85 |  0  |  1  |      001 ( 1)
  90 |  0  |  0  |      001 ( 1)
*/