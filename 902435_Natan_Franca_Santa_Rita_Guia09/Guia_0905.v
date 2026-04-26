// -------------------------
// Guia_0905 - pulse com marcacao 5ut na borda de subida
// Nome: Natan França Santa Rita
// Matricula: 902435
// -------------------------

`include "clock.v"


module pulse_q5 ( signal, clock );
input clock;
output signal;
reg signal;
always @ ( posedge clock )
    begin
    signal = 1'b1;
    #5 signal = 1'b0;
    end
endmodule


module Guia_0905;
wire clock;
clock clk ( clock );

wire p1;
pulse_q5 pls1 ( p1, clock );

initial begin
    $dumpfile ( "Guia_0905.vcd" );
    $dumpvars ( 1, clock, p1 );
    #480 $finish;
end
endmodule