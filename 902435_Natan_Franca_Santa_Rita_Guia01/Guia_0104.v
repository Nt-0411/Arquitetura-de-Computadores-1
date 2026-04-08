/*
 Guia_0104.v
902435 - Natan Franca Santa Rita
*/
module Guia_0104;
// define data
  integer x = 0;
  reg [7:0] a = 8'b00010101, b= 8'b00011000, c = 8'b00100101, d= 8'b00101101, e= 8'b00110101; // binary (bits - little endian)
// actions

function [31:0] Dec2Base4;
    input integer valor;
    integer temp, i, acumulado;
    begin
        temp = valor;
        i = 0;
        acumulado = 0;
        while (temp > 0) begin
            acumulado = acumulado + (temp % 4) * (10**i);
            temp = temp / 4;
            i = i + 1;
        end
        Dec2Base4 = acumulado;
    end
endfunction

 initial
 begin : main
 $display ( "Guia_0104 - Tests" );
 x = a;
 x = Dec2Base4(x);
 $display ( "a.) %b (2) = [%2b][%2b][%2b][%2b] = %0d (4)", a, a[7:6], a[5:4], a[3:2], a[1:0], x );

 $display ( "b.) %b (2) = [0%2b][%3b][%3b] = %o (8)", b, b[7:6], b[5:3], b[2:0], b);

 $display ( "c.) %b (2) = [%4b][%4b] = %X (16)", c, c[7:4], c[3:0], c );

 $display ( "d.) %b (2) = [0%2b][%3b][%3b] = %o (8)", d, d[7:6], d[5:3], d[2:0], d);

 x = e;
 x = Dec2Base4(x);
 $display ( "e.) %b (2) = [%2b][%2b][%2b][%2b] = %0d (4)", e, e[7:6], e[5:4], e[3:2], e[1:0], x );



 end // main
endmodule // Guia_0104

// Teste e Resultados
// Guia 01 - Ex04b

/*Guia_0104 - Tests
a.) 00010101 (2) = [00][01][01][01] = 111 (4)
b.) 00011000 (2) = [000][011][000] = 030 (8)
c.) 00100101 (2) = [0010][0101] = 25 (16)
d.) 00101101 (2) = [000][101][101] = 055 (8)
e.) 00110101 (2) = [00][11][01][01] = 311 (4)*/