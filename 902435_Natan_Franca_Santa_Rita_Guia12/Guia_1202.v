// Natan Franca Santa Rita - 902435
// Guia_1202.v 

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

module ram_1x8 (
    output [7:0] out,
    input [7:0] in,
    input addr,
    input rw,
    input clk,
    input clr
);
    ram_1x4 lower_nibble (
        .out(out[3:0]),
        .in(in[3:0]),
        .addr(addr),
        .rw(rw),
        .clk(clk),
        .clr(clr)
    );

    ram_1x4 upper_nibble (
        .out(out[7:4]),
        .in(in[7:4]),
        .addr(addr),
        .rw(rw),
        .clk(clk),
        .clr(clr)
    );
endmodule

module tb_ram_1x8;
    reg [7:0] in;
    reg addr;
    reg rw;
    reg clk;
    reg clr;
    wire [7:0] out;

    ram_1x8 uut (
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
        $display("Tempo | CLR | ADDR | RW |    IN    |   OUT    ");
        $monitor("%5d |  %b  |   %b  |  %b | %b | %b", $time, clr, addr, rw, in, out);

        clr = 1; addr = 0; rw = 0; in = 8'b00000000;
        #10;
        
        clr = 0;
        #10;
        
        addr = 1; rw = 1; in = 8'b11001010;
        #10;
        
        rw = 0;
        #10;
        
        addr = 0;
        #10;
        
        addr = 1; rw = 1; in = 8'b00110101;
        #10;
        
        rw = 0;
        #10;
        
        $finish;
    end
endmodule

/*
TESTES E RESULTADOS 

Tempo | CLR | ADDR | RW |    IN    |   OUT    
    0 |  1  |   0  |  0 | 00000000 | 00000000
   10 |  0  |   0  |  0 | 00000000 | 00000000
   20 |  0  |   1  |  1 | 11001010 | 00000000
   25 |  0  |   1  |  1 | 11001010 | 11001010
   30 |  0  |   1  |  0 | 11001010 | 11001010
   40 |  0  |   0  |  0 | 11001010 | 00000000
   50 |  0  |   1  |  1 | 00110101 | 11001010
   55 |  0  |   1  |  1 | 00110101 | 00110101
   60 |  0  |   1  |  0 | 00110101 | 00110101
*/