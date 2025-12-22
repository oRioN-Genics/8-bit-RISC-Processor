`include "program_counter.v"

module tb_program_counter;
    reg clk, reset, jump;
    reg [7:0] jump_address;
    wire [7:0] pc_out;

    program_counter uut (
        .clk(clk),
        .reset(reset),
        .jump(jump),
        .jump_address(jump_address),
        .pc_out(pc_out)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_program_counter);

        $monitor("Time=%0t | Reset=%b | PC=%b | jump=%b", $time, reset, pc_out, jump);
        reset = 1; jump = 0; jump_address = 8'd0; #10;
        reset = 0; #30;       
        jump = 1; jump_address = 8'd10; #10;
        jump = 0; #40 ;

        $finish;
    end
endmodule
