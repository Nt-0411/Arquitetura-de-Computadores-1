// Natan Franca Santa Rita - 902435
// Guia_1301 - Contador Assincrono Decrescente 6 bits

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

endmodule // jkff

module contador_assincrono_decrescente_6bits ( output [5:0] q, input clk, input clr );

wire [5:0] qnot;

jkff ff0 (q[0], qnot[0], 1'b1, 1'b1, clk,  1'b0, clr);
jkff ff1 (q[1], qnot[1], 1'b1, 1'b1, q[0], 1'b0, clr);
jkff ff2 (q[2], qnot[2], 1'b1, 1'b1, q[1], 1'b0, clr);
jkff ff3 (q[3], qnot[3], 1'b1, 1'b1, q[2], 1'b0, clr);
jkff ff4 (q[4], qnot[4], 1'b1, 1'b1, q[3], 1'b0, clr);
jkff ff5 (q[5], qnot[5], 1'b1, 1'b1, q[4], 1'b0, clr);

endmodule

module Guia_1301;

reg clk, clr;
wire [5:0] q;

contador_assincrono_decrescente_6bits counter (q, clk, clr);

initial begin
    clk = 0;
    clr = 1;
    #10 clr = 0;
end

always #5 clk = ~clk;

initial begin
    $display("Natan Franca Santa Rita - 902435");
    $display("Guia_1301 - Contador Assincrono Decrescente 6 bits");
    $display("Time | CLR | CLK | Contagem");
    $monitor("%4d |  %b  |  %b  | %b (%2d)", $time, clr, clk, q, q);
    #100 $finish;
end

endmodule

/* TESTES E RESULTADOS 
Natan Franca Santa Rita - 902435
Guia_1301 - Contador Assincrono Decrescente 6 bits
Time | CLR | CLK | Contagem
   0 |  1  |  0  | 000000 ( 0)
   5 |  1  |  1  | 000000 ( 0)
  10 |  0  |  0  | 000000 ( 0)
  15 |  0  |  1  | 111111 (63)
  20 |  0  |  0  | 111111 (63)
  25 |  0  |  1  | 111110 (62)
  30 |  0  |  0  | 111110 (62)
  35 |  0  |  1  | 111101 (61)
  40 |  0  |  0  | 111101 (61)
  45 |  0  |  1  | 111100 (60)
  50 |  0  |  0  | 111100 (60)
  55 |  0  |  1  | 111011 (59)
  60 |  0  |  0  | 111011 (59)
  65 |  0  |  1  | 111010 (58)
  70 |  0  |  0  | 111010 (58)
  75 |  0  |  1  | 111001 (57)
  80 |  0  |  0  | 111001 (57)
  85 |  0  |  1  | 111000 (56)
  90 |  0  |  0  | 111000 (56)
  95 |  0  |  1  | 110111 (55)
Guia_1301.v:60: $finish called at 100 (1s)
 100 |  0  |  0  | 110111 (55)
 */