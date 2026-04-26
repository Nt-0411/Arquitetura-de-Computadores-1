// -------------------------
// Guia_0907 - pulse com marcacao 4ut no nivel alto do clock
// Nome: Natan França Santa Rita
// Matricula: 902435
// -------------------------

`include "clock.v"


module pulse_q7 ( signal, clock );
input clock;
output signal;
reg signal;
always @ ( clock )
    begin
    signal = 1'b1;
    #4 signal = 1'b0;
    end
endmodule


module Guia_0907;
wire clock;
clock clk ( clock );

wire p1;
pulse_q7 pls1 ( p1, clock );

initial begin
    $dumpfile ( "Guia_0907.vcd" );
    $dumpvars ( 1, clock, p1 );
    #480 $finish;
end
endmodule