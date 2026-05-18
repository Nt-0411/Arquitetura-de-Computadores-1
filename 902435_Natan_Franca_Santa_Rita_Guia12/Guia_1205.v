// Natan Franca Santa Rita - 902435
// Guia_1205.v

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

module ram_4x8 (
    output [7:0] out,
    input [7:0] in,
    input [1:0] addr,
    input rw,
    input clk,
    input clr
);
    wire not_addr1;
    wire rw0, rw1;
    wire [7:0] out_bank0;
    wire [7:0] out_bank1;
    wire [7:0] mux_and0;
    wire [7:0] mux_and1;

    not (not_addr1, addr[1]);
    and (rw0, rw, not_addr1);
    and (rw1, rw, addr[1]);

    ram_2x4 bank0_lower (.out(out_bank0[3:0]), .in(in[3:0]), .addr(addr[0]), .rw(rw0), .clk(clk), .clr(clr));
    ram_2x4 bank0_upper (.out(out_bank0[7:4]), .in(in[7:4]), .addr(addr[0]), .rw(rw0), .clk(clk), .clr(clr));

    ram_2x4 bank1_lower (.out(out_bank1[3:0]), .in(in[3:0]), .addr(addr[0]), .rw(rw1), .clk(clk), .clr(clr));
    ram_2x4 bank1_upper (.out(out_bank1[7:4]), .in(in[7:4]), .addr(addr[0]), .rw(rw1), .clk(clk), .clr(clr));

    and (mux_and0[0], out_bank0[0], not_addr1);
    and (mux_and0[1], out_bank0[1], not_addr1);
    and (mux_and0[2], out_bank0[2], not_addr1);
    and (mux_and0[3], out_bank0[3], not_addr1);
    and (mux_and0[4], out_bank0[4], not_addr1);
    and (mux_and0[5], out_bank0[5], not_addr1);
    and (mux_and0[6], out_bank0[6], not_addr1);
    and (mux_and0[7], out_bank0[7], not_addr1);

    and (mux_and1[0], out_bank1[0], addr[1]);
    and (mux_and1[1], out_bank1[1], addr[1]);
    and (mux_and1[2], out_bank1[2], addr[1]);
    and (mux_and1[3], out_bank1[3], addr[1]);
    and (mux_and1[4], out_bank1[4], addr[1]);
    and (mux_and1[5], out_bank1[5], addr[1]);
    and (mux_and1[6], out_bank1[6], addr[1]);
    and (mux_and1[7], out_bank1[7], addr[1]);

    or (out[0], mux_and0[0], mux_and1[0]);
    or (out[1], mux_and0[1], mux_and1[1]);
    or (out[2], mux_and0[2], mux_and1[2]);
    or (out[3], mux_and0[3], mux_and1[3]);
    or (out[4], mux_and0[4], mux_and1[4]);
    or (out[5], mux_and0[5], mux_and1[5]);
    or (out[6], mux_and0[6], mux_and1[6]);
    or (out[7], mux_and0[7], mux_and1[7]);
endmodule


module ram_8x8 (
    output [7:0] out,
    input [7:0] in,
    input [2:0] addr,
    input rw,
    input clk,
    input clr
);
    wire not_addr2;
    wire rw_a, rw_b;
    wire [7:0] out_a;
    wire [7:0] out_b;
    wire [7:0] mux_a;
    wire [7:0] mux_b;

    not (not_addr2, addr[2]);


    and (rw_a, rw, not_addr2);
    and (rw_b, rw, addr[2]);

    ram_4x8 bank_a (
        .out(out_a),
        .in(in),
        .addr(addr[1:0]),
        .rw(rw_a),
        .clk(clk),
        .clr(clr)
    );

    ram_4x8 bank_b (
        .out(out_b),
        .in(in),
        .addr(addr[1:0]),
        .rw(rw_b),
        .clk(clk),
        .clr(clr)
    );

    and (mux_a[0], out_a[0], not_addr2);
    and (mux_a[1], out_a[1], not_addr2);
    and (mux_a[2], out_a[2], not_addr2);
    and (mux_a[3], out_a[3], not_addr2);
    and (mux_a[4], out_a[4], not_addr2);
    and (mux_a[5], out_a[5], not_addr2);
    and (mux_a[6], out_a[6], not_addr2);
    and (mux_a[7], out_a[7], not_addr2);

    and (mux_b[0], out_b[0], addr[2]);
    and (mux_b[1], out_b[1], addr[2]);
    and (mux_b[2], out_b[2], addr[2]);
    and (mux_b[3], out_b[3], addr[2]);
    and (mux_b[4], out_b[4], addr[2]);
    and (mux_b[5], out_b[5], addr[2]);
    and (mux_b[6], out_b[6], addr[2]);
    and (mux_b[7], out_b[7], addr[2]);

    or (out[0], mux_a[0], mux_b[0]);
    or (out[1], mux_a[1], mux_b[1]);
    or (out[2], mux_a[2], mux_b[2]);
    or (out[3], mux_a[3], mux_b[3]);
    or (out[4], mux_a[4], mux_b[4]);
    or (out[5], mux_a[5], mux_b[5]);
    or (out[6], mux_a[6], mux_b[6]);
    or (out[7], mux_a[7], mux_b[7]);
endmodule

module tb_ram_8x8;
    reg [7:0] in;
    reg [2:0] addr;
    reg rw;
    reg clk;
    reg clr;
    wire [7:0] out;

    ram_8x8 uut (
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
        $display("Tempo | CLR  | ADDR | RW |    IN    |   OUT    ");
        $monitor("%5d |  %b  |  %b  |  %b | %b | %b", $time, clr, addr, rw, in, out);


        clr = 1; addr = 3'b000; rw = 0; in = 8'b00000000;
        #10;
        clr = 0;
        #10;

        addr = 3'b000; rw = 1; in = 8'b10101010; #10;
        addr = 3'b001; rw = 1; in = 8'b01010101; #10;
        addr = 3'b010; rw = 1; in = 8'b11001100; #10;
        addr = 3'b011; rw = 1; in = 8'b00110011; #10;
        addr = 3'b100; rw = 1; in = 8'b11110000; #10;
        addr = 3'b101; rw = 1; in = 8'b00001111; #10;
        addr = 3'b110; rw = 1; in = 8'b10011001; #10;
        addr = 3'b111; rw = 1; in = 8'b01100110; #10;

        rw = 0;
        #10;

        addr = 3'b000; #10;
        addr = 3'b001; #10;
        addr = 3'b010; #10;
        addr = 3'b011; #10;
        addr = 3'b100; #10;
        addr = 3'b101; #10;
        addr = 3'b110; #10;
        addr = 3'b111; #10;

        $finish;
    end
endmodule

/*
TESTES E RESULTADOS

Tempo | CLR  | ADDR | RW |    IN    |   OUT    
    0 |  1  |  000  |  0 | 00000000 | 00000000
   10 |  0  |  000  |  0 | 00000000 | 00000000
   20 |  0  |  000  |  1 | 10101010 | 00000000
   25 |  0  |  000  |  1 | 10101010 | 10101010
   30 |  0  |  001  |  1 | 01010101 | 00000000
   35 |  0  |  001  |  1 | 01010101 | 01010101
   40 |  0  |  010  |  1 | 11001100 | 00000000
   45 |  0  |  010  |  1 | 11001100 | 11001100
   50 |  0  |  011  |  1 | 00110011 | 00000000
   55 |  0  |  011  |  1 | 00110011 | 00110011
   60 |  0  |  100  |  1 | 11110000 | 00000000
   65 |  0  |  100  |  1 | 11110000 | 11110000
   70 |  0  |  101  |  1 | 00001111 | 00000000
   75 |  0  |  101  |  1 | 00001111 | 00001111
   80 |  0  |  110  |  1 | 10011001 | 00000000
   85 |  0  |  110  |  1 | 10011001 | 10011001
   90 |  0  |  111  |  1 | 01100110 | 00000000
   95 |  0  |  111  |  1 | 01100110 | 01100110
  100 |  0  |  111  |  0 | 01100110 | 01100110
  110 |  0  |  000  |  0 | 01100110 | 10101010
  120 |  0  |  001  |  0 | 01100110 | 01010101
  130 |  0  |  010  |  0 | 01100110 | 11001100
  140 |  0  |  011  |  0 | 01100110 | 00110011
  150 |  0  |  100  |  0 | 01100110 | 11110000
  160 |  0  |  101  |  0 | 01100110 | 00001111
  170 |  0  |  110  |  0 | 01100110 | 10011001
  180 |  0  |  111  |  0 | 01100110 | 01100110
*/
