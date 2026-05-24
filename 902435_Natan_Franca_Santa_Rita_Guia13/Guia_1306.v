// Natan Franca Santa Rita - 902435
// Guia_1306 - Contador em Anel 6 bits

module jkff ( output q, output qnot,
              input j, input k,
              input clk, input preset, input clear );

reg q, qnot;

always @( posedge clk or
          posedge preset or
          posedge clear )
begin
    if ( clear )      begin q <= 0; qnot <= 1; end
    else
    if ( preset )     begin q <= 1; qnot <= 0; end
    else
    if ( j & ~k )     begin q <= 1; qnot <= 0; end
    else
    if ( ~j & k )     begin q <= 0; qnot <= 1; end
    else
    if ( j & k )      begin q <= ~q; qnot <= ~qnot; end
end

endmodule

module contador_anel_6bits ( output [5:0] q, input clk, input start );

wire [5:0] qnot;

jkff ff5 (q[5], qnot[5], q[0], qnot[0], clk, start, 1'b0);
jkff ff4 (q[4], qnot[4], q[5], qnot[5], clk, 1'b0,  start);
jkff ff3 (q[3], qnot[3], q[4], qnot[4], clk, 1'b0,  start);
jkff ff2 (q[2], qnot[2], q[3], qnot[3], clk, 1'b0,  start);
jkff ff1 (q[1], qnot[1], q[2], qnot[2], clk, 1'b0,  start);
jkff ff0 (q[0], qnot[0], q[1], qnot[1], clk, 1'b0,  start);

endmodule

module Guia_1306;

reg clk, start;
wire [5:0] q;

contador_anel_6bits counter (q, clk, start);

initial begin
    clk = 0;
    start = 1;
    #10 start = 0;
end

always #5 clk = ~clk;

initial begin
    $display("Natan Franca Santa Rita - 902435");
    $display("Guia_1306 - Contador em Anel 6 bits");
    $display("Time | Start | CLK | Contagem");
    $monitor("%4d |   %b   |  %b  | %b (%2d)", $time, start, clk, q, q);
    #85 $finish;
end

endmodule

/*
TESTES E RESULTADOS 
Natan Franca Santa Rita - 902435
Guia_1306 - Contador em Anel 6 bits
Time | Start | CLK | Contagem
   0 |   1   |  0  | 100000 (32)
   5 |   1   |  1  | 100000 (32)
  10 |   0   |  0  | 100000 (32)
  15 |   0   |  1  | 010000 (16)
  20 |   0   |  0  | 010000 (16)
  25 |   0   |  1  | 001000 ( 8)
  30 |   0   |  0  | 001000 ( 8)
  35 |   0   |  1  | 000100 ( 4)
  40 |   0   |  0  | 000100 ( 4)
  45 |   0   |  1  | 000010 ( 2)
  50 |   0   |  0  | 000010 ( 2)
  55 |   0   |  1  | 000001 ( 1)
  60 |   0   |  0  | 000001 ( 1)
  65 |   0   |  1  | 100000 (32)
  70 |   0   |  0  | 100000 (32)
  75 |   0   |  1  | 010000 (16)
  80 |   0   |  0  | 010000 (16)
*/