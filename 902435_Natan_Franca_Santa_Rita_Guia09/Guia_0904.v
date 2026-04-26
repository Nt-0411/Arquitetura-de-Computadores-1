// -------------------------
// Guia_0904 - pulse com frequencia dobro do clock base
// Nome: Natan França Santa Rita
// Matricula: 902435
// -------------------------

`include "clock.v"

module pulse_q4 ( signal, clock );
input clock;
output signal;
reg signal;
always @ ( posedge clock )
    begin
    signal = 1'b1;
    #6 signal = 1'b0;
    #6 signal = 1'b1;
    #6 signal = 1'b0;
    #6 signal = 1'b1;
    #6 signal = 1'b0;
    #6 signal = 1'b1;
    #6 signal = 1'b0;
    end
endmodule


module Guia_0904;
wire clock;
clock clk ( clock );

wire p1;
pulse_q4 pls1 ( p1, clock );

initial begin
    $dumpfile ( "Guia_0904.vcd" );
    $dumpvars ( 1, clock, p1 );
    #480 $finish;
end
endmodule