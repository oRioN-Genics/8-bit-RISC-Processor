module InstructionMemory (
    input wire clk,
    input wire [7:0] address,
    output reg [7:0] instr
);

reg [7:0] instr_mem [255:0];

always @(posedge clk) begin
    instr <= instr_mem[address];
end

endmodule