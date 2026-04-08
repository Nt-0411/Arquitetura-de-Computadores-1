/*
 Guia_0203.v
 902435 - Natan Franca Santa Rita
*/

module Guia_0203;
// define data

 reg [7:0] Ia = 8'b00000000;
 reg [7:0] Ra =8'b00101100;
 reg [7:0] Ib = 8'b00000000;
 reg [7:0] Rb = 8'b10001100;
 reg [7:0] Ic = 8'b00000000;
 reg [7:0] Rc = 8'b10110000;
 reg [7:0] Id = 8'b00000001;
 reg [7:0] Rd = 8'b11001000;
 reg [7:0] Ie = 8'b00001101;
 reg [7:0] Re = 8'b10010000;

//actions
initial 
 begin : main
  $display("Guia_0203 - Tests");
  $display("a.) %8b.%8b (2) = %0d.%d%d%d (4)", Ia, Ra, Ia[0:0], Ra[7:6], Ra[5:4], Ra[3:2]);
  $display("b.) %8b.%8b (2) = %o.%o%o%o (8)", Ib, Rb, Ib[0:0], Rb[7:5], Rb[4:2], Rb[1:0]);
  $display("c.) %8b.%8b (2) = %x.%x%x (16)", Ic, Rc, Ic[0:0], Rc[7:4], Rc[3:0]);
  $display("d.) %8b.%8b (2) = %o.%o%o%o (8)", Id, Rd, Id[0:0], Rd[7:5], Rd[4:2], Rd[1:0]);
  $display("e.) %8b.%8b (2) =  %0x.%x%x (16)", Ie, Re, Ie[3:0], Re[7:4], Re[3:0]);
 end // main

endmodule // Guia_0203


// Teste e Resultados
// Guia 02 - Ex03b

/*
Guia_0203 - Tests
a.) 00000000.00101100 (2) = 0.023 (4)
b.) 00000000.10001100 (2) = 0.430 (8)
c.) 00000000.10110000 (2) = 0.b0 (16)
d.) 00000001.11001000 (2) = 1.620 (8)
e.) 00001101.10010000 (2) =  d.90 (16)
*/