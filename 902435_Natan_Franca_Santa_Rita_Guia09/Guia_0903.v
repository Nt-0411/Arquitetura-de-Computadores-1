// -------------------------
// Guia_0903 - pulse com frequencia 1/4 do clock base
// Nome: Natan França Santa Rita
// Matricula: 902435
// -------------------------
`include "clock.v"

module pulse_q3 ( signal, clock );
input clock;
output signal;
reg signal;
always @ ( posedge clock )
    begin
    signal = 1'b1;
    #36 signal = 1'b0;
    #36 signal = 1'b1;
    end
endmodule


module Guia_0903;
wire clock;
clock clk ( clock );

wire p1;
pulse_q3 pls1 ( p1, clock );

initial begin
    $dumpfile ( "Guia_0903.vcd" );
    $dumpvars ( 1, clock, p1 );
    #480 $finish;
end
endmodule