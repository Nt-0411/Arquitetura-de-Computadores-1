// Natan Franca Santa Rita - 902435
// Guia_1302 - Contador Assincrono Crescente 6 bits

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

module contador_assincrono_crescente_6bits ( output [5:0] q, input clk, input clr );

wire [5:0] qnot;

jkff ff0 (q[0], qnot[0], 1'b1, 1'b1, clk,     1'b0, clr);
jkff ff1 (q[1], qnot[1], 1'b1, 1'b1, qnot[0], 1'b0, clr);
jkff ff2 (q[2], qnot[2], 1'b1, 1'b1, qnot[1], 1'b0, clr);
jkff ff3 (q[3], qnot[3], 1'b1, 1'b1, qnot[2], 1'b0, clr);
jkff ff4 (q[4], qnot[4], 1'b1, 1'b1, qnot[3], 1'b0, clr);
jkff ff5 (q[5], qnot[5], 1'b1, 1'b1, qnot[4], 1'b0, clr);

endmodule

module Guia_1302;

reg clk, clr;
wire [5:0] q;

contador_assincrono_crescente_6bits counter (q, clk, clr);

initial begin
    clk = 0;
    clr = 1;
    #10 clr = 0;
end

always #5 clk = ~clk;

initial begin
    $display("Natan Franca Santa Rita - 902435");
    $display("Guia_1302 - Contador Assincrono Crescente 6 bits");
    $display("Time | CLR | CLK | Contagem");
    $monitor("%4d |  %b  |  %b  | %b (%2d)", $time, clr, clk, q, q);
    #105 $finish;
end

endmodule

/*
TESTES E RESULTADOS 
Natan Franca Santa Rita - 902435
Guia_1302 - Contador Assincrono Crescente 6 bits
Time | CLR | CLK | Contagem
   0 |  1  |  0  | 000000 ( 0)
   5 |  1  |  1  | 000000 ( 0)
  10 |  0  |  0  | 000000 ( 0)
  15 |  0  |  1  | 000001 ( 1)
  20 |  0  |  0  | 000001 ( 1)
  25 |  0  |  1  | 000010 ( 2)
  30 |  0  |  0  | 000010 ( 2)
  35 |  0  |  1  | 000011 ( 3)
  40 |  0  |  0  | 000011 ( 3)
  45 |  0  |  1  | 000100 ( 4)
  50 |  0  |  0  | 000100 ( 4)
  55 |  0  |  1  | 000101 ( 5)
  60 |  0  |  0  | 000101 ( 5)
  65 |  0  |  1  | 000110 ( 6)
  70 |  0  |  0  | 000110 ( 6)
  75 |  0  |  1  | 000111 ( 7)
  80 |  0  |  0  | 000111 ( 7)
  85 |  0  |  1  | 001000 ( 8)
  90 |  0  |  0  | 001000 ( 8)
  95 |  0  |  1  | 001001 ( 9)
 100 |  0  |  0  | 001001 ( 9)
Guia_1302.v:60: $finish called at 105 (1s)
 105 |  0  |  1  | 001010 (10)
*/