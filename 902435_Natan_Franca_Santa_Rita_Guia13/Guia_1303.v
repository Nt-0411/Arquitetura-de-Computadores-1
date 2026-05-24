// Natan Franca Santa Rita - 902435
// Guia_1303 - Contador Assincrono Decadico Crescente 5 bits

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

module contador_assincrono_decadico_crescente_5bits ( output [4:0] q, input clk, input clr_ext );

wire [4:0] qnot;
wire clr_logic, clr;

and and1 (clr_logic, q[1], q[3]);

or  or1  (clr, clr_ext, clr_logic);

jkff ff0 (q[0], qnot[0], 1'b1, 1'b1, clk,     1'b0, clr);
jkff ff1 (q[1], qnot[1], 1'b1, 1'b1, qnot[0], 1'b0, clr);
jkff ff2 (q[2], qnot[2], 1'b1, 1'b1, qnot[1], 1'b0, clr);
jkff ff3 (q[3], qnot[3], 1'b1, 1'b1, qnot[2], 1'b0, clr);
jkff ff4 (q[4], qnot[4], 1'b1, 1'b1, qnot[3], 1'b0, clr);

endmodule

module Guia_1303;

reg clk, clr_ext;
wire [4:0] q;

contador_assincrono_decadico_crescente_5bits counter (q, clk, clr_ext);

initial begin
    clk = 0;
    clr_ext = 1;
    #10 clr_ext = 0;
end

always #5 clk = ~clk;

initial begin
    $display("Natan Franca Santa Rita - 902435");
    $display("Guia_1303 - Contador Assincrono Decadico Crescente 5 bits");
    $display("Time | CLR | CLK | Contagem");
    $monitor("%4d |  %b  |  %b  | %b (%2d)", $time, clr_ext, clk, q, q);
    #125 $finish;
end

endmodule

/*
TESTES E RESULTADOS 
Natan Franca Santa Rita - 902435
Guia_1303 - Contador Assincrono Decadico Crescente 5 bits
Time | CLR | CLK | Contagem
   0 |  1  |  0  | 00000 ( 0)
   5 |  1  |  1  | 00000 ( 0)
  10 |  0  |  0  | 00000 ( 0)
  15 |  0  |  1  | 00001 ( 1)
  20 |  0  |  0  | 00001 ( 1)
  25 |  0  |  1  | 00010 ( 2)
  30 |  0  |  0  | 00010 ( 2)
  35 |  0  |  1  | 00011 ( 3)
  40 |  0  |  0  | 00011 ( 3)
  45 |  0  |  1  | 00100 ( 4)
  50 |  0  |  0  | 00100 ( 4)
  55 |  0  |  1  | 00101 ( 5)
  60 |  0  |  0  | 00101 ( 5)
  65 |  0  |  1  | 00110 ( 6)
  70 |  0  |  0  | 00110 ( 6)
  75 |  0  |  1  | 00111 ( 7)
  80 |  0  |  0  | 00111 ( 7)
  85 |  0  |  1  | 01000 ( 8)
  90 |  0  |  0  | 01000 ( 8)
  95 |  0  |  1  | 01001 ( 9)
 100 |  0  |  0  | 01001 ( 9)
 105 |  0  |  1  | 00000 ( 0)
 110 |  0  |  0  | 00000 ( 0)
 115 |  0  |  1  | 00001 ( 1)
 120 |  0  |  0  | 00001 ( 1)
Guia_1303.v:64: $finish called at 125 (1s)
 125 |  0  |  1  | 00010 ( 2)
*/