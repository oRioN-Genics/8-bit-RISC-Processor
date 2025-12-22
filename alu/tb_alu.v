`include "alu.v"

module tb_alu;
    reg [7:0] a;
    reg [7:0] b;
    reg [2:0] opcode;
    wire [7:0] result;
    wire zero_flag;

    alu uut (
        .a(a), 
        .b(b), 
        .opcode(opcode), 
        .result(result), 
        .zero_flag(zero_flag)
    );

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_alu);

        $monitor("Time=%0t | Op=%b | A=%d B=%d | Result=%d | ZeroFlag=%b", 
                 $time, opcode, a, b, result, zero_flag);

        a = 10; b = 5; opcode = 3'b000;
        #10;

        a = 20; b = 5; opcode = 3'b001;
        #10;

        a = 5; b = 5; opcode = 3'b001;
        #10;

        a = 255; b = 1; opcode = 3'b000;
        #10;

        opcode = 3'b111;
        #10;

        $finish;
    end

endmodule