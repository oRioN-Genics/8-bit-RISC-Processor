module InstructionMemory (
    input wire [7:0] addr, 
    output reg [7:0] instr
);

    reg [15:0] mem [0:255];

    initial begin
        $readmemh("program.hex", mem);
    end

    always @(*) begin
        instr = mem[addr];
    end

endmodule