// Natan Franca Santa Rita - 902435
// Guia_1304 - Contador Assincrono Decadico Decrescente 5 bits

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

module contador_assincrono_decadico_decrescente_5bits ( output [4:0] q, input clk, input clr_ext );

wire [4:0] qnot;
wire and_out, force_preset, force_clear;

and and1 (and_out, q[0], q[1], q[2], q[3], q[4]);

or or1 (force_preset, clr_ext, and_out);
or or2 (force_clear,  clr_ext, and_out);

jkff ff0 (q[0], qnot[0], 1'b1, 1'b1, clk,  force_preset, 1'b0);
jkff ff1 (q[1], qnot[1], 1'b1, 1'b1, q[0], 1'b0,         force_clear);
jkff ff2 (q[2], qnot[2], 1'b1, 1'b1, q[1], 1'b0,         force_clear);
jkff ff3 (q[3], qnot[3], 1'b1, 1'b1, q[2], force_preset, 1'b0);
jkff ff4 (q[4], qnot[4], 1'b1, 1'b1, q[3], 1'b0,         force_clear);

endmodule

module Guia_1304;

reg clk, clr_ext;
wire [4:0] q;

contador_assincrono_decadico_decrescente_5bits counter (q, clk, clr_ext);

initial begin
    clk = 0;
    clr_ext = 1;
    #10 clr_ext = 0;
end

always #5 clk = ~clk;

initial begin
    $display("Natan Franca Santa Rita - 902435");
    $display("Guia_1304 - Contador Assincrono Decadico Decrescente 5 bits");
    $display("Time | CLR | CLK | Contagem");
    $monitor("%4d |  %b  |  %b  | %b (%2d)", $time, clr_ext, clk, q, q);
    #135 $finish;
end

endmodule

/*
TESTES E RESULTADOS 
Natan Franca Santa Rita - 902435
Guia_1304 - Contador Assincrono Decadico Decrescente 5 bits
Time | CLR | CLK | Contagem
   0 |  1  |  0  | 01001 ( 9)
   5 |  1  |  1  | 01001 ( 9)
  10 |  0  |  0  | 01001 ( 9)
  15 |  0  |  1  | 01000 ( 8)
  20 |  0  |  0  | 01000 ( 8)
  25 |  0  |  1  | 00111 ( 7)
  30 |  0  |  0  | 00111 ( 7)
  35 |  0  |  1  | 00110 ( 6)
  40 |  0  |  0  | 00110 ( 6)
  45 |  0  |  1  | 00101 ( 5)
  50 |  0  |  0  | 00101 ( 5)
  55 |  0  |  1  | 00100 ( 4)
  60 |  0  |  0  | 00100 ( 4)
  65 |  0  |  1  | 00011 ( 3)
  70 |  0  |  0  | 00011 ( 3)
  75 |  0  |  1  | 00010 ( 2)
  80 |  0  |  0  | 00010 ( 2)
  85 |  0  |  1  | 00001 ( 1)
  90 |  0  |  0  | 00001 ( 1)
  95 |  0  |  1  | 00000 ( 0)
 100 |  0  |  0  | 00000 ( 0)
 105 |  0  |  1  | 01001 ( 9)
 110 |  0  |  0  | 01001 ( 9)
 115 |  0  |  1  | 01000 ( 8)
 120 |  0  |  0  | 01000 ( 8)
 125 |  0  |  1  | 00111 ( 7)
 130 |  0  |  0  | 00111 ( 7)
*/