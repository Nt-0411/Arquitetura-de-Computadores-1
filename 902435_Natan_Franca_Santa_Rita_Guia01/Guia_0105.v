/*
 Guia_0105.v
902435 - Natan Franca Santa Rita
*/
module Guia_0105;
// define data

 integer x = 0; // decimal
 reg [7:0] bi ; // binary
 reg [0:8][7:0] a = "PUC-Minas"; 
 reg [0:6][7:0] b = "2026-01"; 
 reg [0:11][7:0] c ="Minas Gerais";
 reg [0:4][7:0] d;
 reg [0:4][7:0] e;
 integer i;

// actions
 initial
 begin : main
 $display ( "Guia_0105 - Tests" );

  $write ( "a.) PUC-Minas = " );
  for (i = 0; i<= 8; i = i + 1) begin
    $write ( "%h ",a[i] );
  end
  $display ( "(16)" );

  $write ( "b.) 2026-01   = " );
  for (i = 0; i <= 6; i = i + 1) begin
    $write ( "%h ", b[i] );
  end
  $display ( "(16)" );

  $write ( "c.) Minas Gerais = " );
  for (i = 0; i <= 11; i = i + 1) begin
    $write ( "%b ",c[i] );
  end
  $display ( "(2)" );

  d[0] = 8'o115; 
  d[1] = 8'o101; 
  d[2] = 8'o116; 
  d[3] = 8'o110; 
  d[4] = 8'o101;
  $display ( "d.) 115 101 116 110 101 (8) = %c%c%c%c%c", d[0], d[1], d[2], d[3], d[4] );


  e[0] = 8'h54; 
  e[1] = 8'h61;
  e[2] = 8'h72; 
  e[3] = 8'h64; 
  e[4] = 8'h65;
  $display ( "e.) 54 61 72 64 65 (16) = %c%c%c%c%c", e[0], e[1], e[2], e[3], e[4] );
 

 end // main
endmodule // Guia_0105

// Teste e Resultados
// Guia 01 - Ex05b

/*
Guia_0105 - Tests
a.) PUC-Minas = 50 55 43 2d 4d 69 6e 61 73 (16)
b.) 2026-01   = 32 30 32 36 2d 30 31 (16)
c.) Minas Gerais = 01001101 01101001 01101110 01100001 01110011 00100000 01000111 01100101 01110010 01100001 01101001 01110011 (2)
d.) 115 101 116 110 101 (8) = MANHA
e.) 54 61 72 64 65 (16) = Tarde
*/