// Natan Franca Santa Rita - 902435
// Guia_1307 - Contador em Anel Torcido 6 bits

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

module contador_anel_torcido_6bits ( output [5:0] q, input clk, input clr );

wire [5:0] qnot;

jkff ff0 (q[0], qnot[0], qnot[5], q[5],    clk, 1'b0, clr);
jkff ff1 (q[1], qnot[1], q[0],    qnot[0], clk, 1'b0, clr);
jkff ff2 (q[2], qnot[2], q[1],    qnot[1], clk, 1'b0, clr);
jkff ff3 (q[3], qnot[3], q[2],    qnot[2], clk, 1'b0, clr);
jkff ff4 (q[4], qnot[4], q[3],    qnot[3], clk, 1'b0, clr);
jkff ff5 (q[5], qnot[5], q[4],    qnot[4], clk, 1'b0, clr);

endmodule

module Guia_1307;

reg clk, clr;
wire [5:0] q;

contador_anel_torcido_6bits counter (q, clk, clr);

initial begin
    clk = 0;
    clr = 1;
    #10 clr = 0;
end

always #5 clk = ~clk;

initial begin
    $display("Natan Franca Santa Rita - 902435");
    $display("Guia_1307 - Contador em Anel Torcido 6 bits");
    $display("Time | CLR | CLK | Contagem");
    $monitor("%4d |  %b  |  %b  | %b (%2d)", $time, clr, clk, q, q);
    #145 $finish;
end

endmodule

/*
TESTES E RESULTADOS 
Natan Franca Santa Rita - 902435
Guia_1307 - Contador em Anel Torcido 6 bits
Time | CLR | CLK | Contagem
   0 |  1  |  0  | 000000 ( 0)
   5 |  1  |  1  | 000000 ( 0)
  10 |  0  |  0  | 000000 ( 0)
  15 |  0  |  1  | 000001 ( 1)
  20 |  0  |  0  | 000001 ( 1)
  25 |  0  |  1  | 000011 ( 3)
  30 |  0  |  0  | 000011 ( 3)
  35 |  0  |  1  | 000111 ( 7)
  40 |  0  |  0  | 000111 ( 7)
  45 |  0  |  1  | 001111 (15)
  50 |  0  |  0  | 001111 (15)
  55 |  0  |  1  | 011111 (31)
  60 |  0  |  0  | 011111 (31)
  65 |  0  |  1  | 111111 (63)
  70 |  0  |  0  | 111111 (63)
  75 |  0  |  1  | 111110 (62)
  80 |  0  |  0  | 111110 (62)
  85 |  0  |  1  | 111100 (60)
  90 |  0  |  0  | 111100 (60)
  95 |  0  |  1  | 111000 (56)
 100 |  0  |  0  | 111000 (56)
 105 |  0  |  1  | 110000 (48)
 110 |  0  |  0  | 110000 (48)
 115 |  0  |  1  | 100000 (32)
 120 |  0  |  0  | 100000 (32)
 125 |  0  |  1  | 000000 ( 0)
 130 |  0  |  0  | 000000 ( 0)
 135 |  0  |  1  | 000001 ( 1)
 140 |  0  |  0  | 000001 ( 1)
*/