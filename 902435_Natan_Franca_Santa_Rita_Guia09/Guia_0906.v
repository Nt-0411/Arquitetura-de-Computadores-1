// -------------------------
// Guia_0906 - pulse com marcacao 2ut na borda de descida
// Nome: Natan França Santa Rita
// Matricula: 902435
// -------------------------

`include "clock.v"

module pulse_q6 ( signal, clock );
input clock;
output signal;
reg signal;
always @ ( negedge clock )
    begin
    signal = 1'b1;
    #2 signal = 1'b0;
    end
endmodule


module Guia_0906;
wire clock;
clock clk ( clock );

wire p1;
pulse_q6 pls1 ( p1, clock );

initial begin
    $dumpfile ( "Guia_0906.vcd" );
    $dumpvars ( 1, clock, p1 );
    #480 $finish;
end
endmodule