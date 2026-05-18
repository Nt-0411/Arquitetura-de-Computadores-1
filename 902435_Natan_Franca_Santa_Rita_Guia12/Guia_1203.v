// Natan Franca Santa Rita - 902435
// Guia_1203.v
module jkff (
    output reg q,
    output reg qnot,
    input j,
    input k,
    input clk,
    input preset,
    input clear
);
    always @(posedge clk or posedge preset or posedge clear) begin
        if (clear) begin 
            q <= 0; 
            qnot <= 1; 
        end
        else if (preset) begin 
            q <= 1; 
            qnot <= 0; 
        end
        else if (j & ~k) begin 
            q <= 1; 
            qnot <= 0; 
        end
        else if (~j & k) begin 
            q <= 0; 
            qnot <= 1; 
        end
        else if (j & k) begin 
            q <= ~q; 
            qnot <= ~qnot; 
        end
    end
endmodule

module ram_1x4 (
    output [3:0] out,
    input [3:0] in,
    input addr,
    input rw,
    input clk,
    input clr
);
    wire clk_ff;
    wire [3:0] not_in;
    wire [3:0] q;
    wire [3:0] qnot;

    and (clk_ff, addr, rw, clk);

    not (not_in[0], in[0]);
    not (not_in[1], in[1]);
    not (not_in[2], in[2]);
    not (not_in[3], in[3]);

    jkff ff0 (q[0], qnot[0], in[0], not_in[0], clk_ff, 1'b0, clr);
    jkff ff1 (q[1], qnot[1], in[1], not_in[1], clk_ff, 1'b0, clr);
    jkff ff2 (q[2], qnot[2], in[2], not_in[2], clk_ff, 1'b0, clr);
    jkff ff3 (q[3], qnot[3], in[3], not_in[3], clk_ff, 1'b0, clr);

    and (out[0], q[0], addr);
    and (out[1], q[1], addr);
    and (out[2], q[2], addr);
    and (out[3], q[3], addr);
endmodule

module ram_2x4 (
    output [3:0] out,
    input [3:0] in,
    input addr,
    input rw,
    input clk,
    input clr
);
    wire not_addr;
    wire [3:0] out0;
    wire [3:0] out1;

    not (not_addr, addr);

    ram_1x4 ram0 (
        .out(out0),
        .in(in),
        .addr(not_addr),
        .rw(rw),
        .clk(clk),
        .clr(clr)
    );

    ram_1x4 ram1 (
        .out(out1),
        .in(in),
        .addr(addr),
        .rw(rw),
        .clk(clk),
        .clr(clr)
    );

    or (out[0], out0[0], out1[0]);
    or (out[1], out0[1], out1[1]);
    or (out[2], out0[2], out1[2]);
    or (out[3], out0[3], out1[3]);

endmodule

module tb_ram_2x4;
    reg [3:0] in;
    reg addr;
    reg rw;
    reg clk;
    reg clr;
    wire [3:0] out;

    ram_2x4 uut (
        .out(out),
        .in(in),
        .addr(addr),
        .rw(rw),
        .clk(clk),
        .clr(clr)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $display("Tempo | CLR | ADDR | RW |  IN  | OUT ");
        $monitor("%5d |  %b  |   %b  |  %b | %b | %b", $time, clr, addr, rw, in, out);

        clr = 1; addr = 0; rw = 0; in = 4'b0000;
        #10;
        
        clr = 0;
        #10;
        
        addr = 0; rw = 1; in = 4'b1010;
        #10;
        
        addr = 1; rw = 1; in = 4'b0101;
        #10;
        
        rw = 0;
        #10;
        
        addr = 0;
        #10;
        
        addr = 1;
        #10;
        
        $finish;
    end
endmodule

/*
TESTES E RESULTADOS

Tempo | CLR | ADDR | RW |  IN  | OUT 
    0 |  1  |   0  |  0 | 0000 | 0000
   10 |  0  |   0  |  0 | 0000 | 0000
   20 |  0  |   0  |  1 | 1010 | 0000
   25 |  0  |   0  |  1 | 1010 | 1010
   30 |  0  |   1  |  1 | 0101 | 0000
   35 |  0  |   1  |  1 | 0101 | 0101
   40 |  0  |   1  |  0 | 0101 | 0101
   50 |  0  |   0  |  0 | 0101 | 1010
   60 |  0  |   1  |  0 | 0101 | 0101
*/