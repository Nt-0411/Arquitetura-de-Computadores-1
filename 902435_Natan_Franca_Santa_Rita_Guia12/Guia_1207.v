// Natan Franca Santa Rita - 902435
// Guia_1207.v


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

    ram_1x4 ram0 (.out(out0), .in(in), .addr(not_addr), .rw(rw), .clk(clk), .clr(clr));
    ram_1x4 ram1 (.out(out1), .in(in), .addr(addr), .rw(rw), .clk(clk), .clr(clr));

    or (out[0], out0[0], out1[0]);
    or (out[1], out0[1], out1[1]);
    or (out[2], out0[2], out1[2]);
    or (out[3], out0[3], out1[3]);
endmodule

module ram_4x4 (
    output [3:0] out,
    input [3:0] in,
    input [1:0] addr,
    input rw,
    input clk,
    input clr
);
    wire not_addr1;
    wire rw0, rw1;
    wire [3:0] out0, out1;
    wire [3:0] mux0, mux1;

    not (not_addr1, addr[1]);
    and (rw0, rw, not_addr1);
    and (rw1, rw, addr[1]);

    ram_2x4 bank0 (.out(out0), .in(in), .addr(addr[0]), .rw(rw0), .clk(clk), .clr(clr));
    ram_2x4 bank1 (.out(out1), .in(in), .addr(addr[0]), .rw(rw1), .clk(clk), .clr(clr));

    and (mux0[0], out0[0], not_addr1); and (mux1[0], out1[0], addr[1]); or (out[0], mux0[0], mux1[0]);
    and (mux0[1], out0[1], not_addr1); and (mux1[1], out1[1], addr[1]); or (out[1], mux0[1], mux1[1]);
    and (mux0[2], out0[2], not_addr1); and (mux1[2], out1[2], addr[1]); or (out[2], mux0[2], mux1[2]);
    and (mux0[3], out0[3], not_addr1); and (mux1[3], out1[3], addr[1]); or (out[3], mux0[3], mux1[3]);
endmodule

module ram_8x4 (
    output [3:0] out,
    input [3:0] in,
    input [2:0] addr,
    input rw,
    input clk,
    input clr
);
    wire not_addr2;
    wire rw0, rw1;
    wire [3:0] out0, out1;
    wire [3:0] mux0, mux1;

    not (not_addr2, addr[2]);
    and (rw0, rw, not_addr2);
    and (rw1, rw, addr[2]);

    ram_4x4 bank0 (.out(out0), .in(in), .addr(addr[1:0]), .rw(rw0), .clk(clk), .clr(clr));
    ram_4x4 bank1 (.out(out1), .in(in), .addr(addr[1:0]), .rw(rw1), .clk(clk), .clr(clr));

    and (mux0[0], out0[0], not_addr2); and (mux1[0], out1[0], addr[2]); or (out[0], mux0[0], mux1[0]);
    and (mux0[1], out0[1], not_addr2); and (mux1[1], out1[1], addr[2]); or (out[1], mux0[1], mux1[1]);
    and (mux0[2], out0[2], not_addr2); and (mux1[2], out1[2], addr[2]); or (out[2], mux0[2], mux1[2]);
    and (mux0[3], out0[3], not_addr2); and (mux1[3], out1[3], addr[2]); or (out[3], mux0[3], mux1[3]);
endmodule

module ram_8x16 (
    output [15:0] out,
    input [15:0] in,
    input [2:0] addr,
    input rw,
    input clk,
    input clr
);
    ram_8x4 nibble0 (.out(out[3:0]),   .in(in[3:0]),   .addr(addr), .rw(rw), .clk(clk), .clr(clr));
    ram_8x4 nibble1 (.out(out[7:4]),   .in(in[7:4]),   .addr(addr), .rw(rw), .clk(clk), .clr(clr));
    ram_8x4 nibble2 (.out(out[11:8]),  .in(in[11:8]),  .addr(addr), .rw(rw), .clk(clk), .clr(clr));
    ram_8x4 nibble3 (.out(out[15:12]), .in(in[15:12]), .addr(addr), .rw(rw), .clk(clk), .clr(clr));
endmodule

module tb_ram_8x16;
    reg [15:0] in;
    reg [2:0] addr;
    reg rw;
    reg clk;
    reg clr;
    wire [15:0] out;

    ram_8x16 uut (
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
        $display("Tempo | CLR | ADDR | RW |        IN        |       OUT        ");
        $monitor("%5d |  %b  |  %b |  %b | %b | %b", $time, clr, addr, rw, in, out);

        clr = 1; addr = 3'b000; rw = 0; in = 16'b0000000000000000;
        #10;
        clr = 0;
        #10;
        
        addr = 3'b000; rw = 1; in = 16'b1010101010101010;
        #10;
        
        addr = 3'b011; rw = 1; in = 16'b0101010101010101;
        #10;
        
        addr = 3'b100; rw = 1; in = 16'b1111000011110000;
        #10;
        
        addr = 3'b111; rw = 1; in = 16'b0000111100001111;
        #10;
        
        rw = 0;
        #10;
        
        addr = 3'b000; #10;
        addr = 3'b011; #10;
        addr = 3'b100; #10;
        addr = 3'b111; #10;
        
        $finish;
    end
endmodule

/*
TESTES E RESULTADOS

Tempo | CLR | ADDR | RW |        IN        |       OUT        
    0 |  1  |  000 |  0 | 0000000000000000 | 0000000000000000
   10 |  0  |  000 |  0 | 0000000000000000 | 0000000000000000
   20 |  0  |  000 |  1 | 1010101010101010 | 0000000000000000
   25 |  0  |  000 |  1 | 1010101010101010 | 1010101010101010
   30 |  0  |  011 |  1 | 0101010101010101 | 0000000000000000
   35 |  0  |  011 |  1 | 0101010101010101 | 0101010101010101
   40 |  0  |  100 |  1 | 1111000011110000 | 0000000000000000
   45 |  0  |  100 |  1 | 1111000011110000 | 1111000011110000
   50 |  0  |  111 |  1 | 0000111100001111 | 0000000000000000
   55 |  0  |  111 |  1 | 0000111100001111 | 0000111100001111
   60 |  0  |  111 |  0 | 0000111100001111 | 0000111100001111
   70 |  0  |  000 |  0 | 0000111100001111 | 1010101010101010
   80 |  0  |  011 |  0 | 0000111100001111 | 0101010101010101
   90 |  0  |  100 |  0 | 0000111100001111 | 1111000011110000
  100 |  0  |  111 |  0 | 0000111100001111 | 0000111100001111
*/