`include "../alu/alu.v"
`include "../control_unit/control_unit.v"
`include "../data_memory/data_memory.v"
`include "../instruction_memory/instruction_memory.v"
`include "../program_counter/program_counter.v"
`include "../register_file/register_file.v"

module cpu(
    input wire clk,
    input wire reset
);
    // PC Wires
    wire [7:0] pc_current;
    wire [7:0] pc_next;
    
    // Instruction Memory Wires
    wire [7:0] instruction;
    
    // Decoding: [7:5] Opcode | [4:3] Dest | [2:1] Src2 | [4:0] JumpTarget
    wire [2:0] opcode = instruction[7:5];
    wire [1:0] rd     = instruction[4:3]; 
    wire [1:0] rs     = instruction[2:1]; 
    wire [4:0] jump_target = instruction[4:0]; 
    
    // Control Unit Signals
    wire reg_write_en;
    wire mem_write_en;
    wire mem_read_en;
    wire mem_to_reg;
    
    // Data Wires
    wire [7:0] read_data1;
    wire [7:0] read_data2;
    wire [7:0] write_back_data; 
    wire [7:0] alu_result;
    wire zero_flag;
    wire [7:0] mem_read_data;

    // --- PC ---
    program_counter pc_unit (
        .clk(clk),
        .reset(reset),
        .jump(opcode == 3'b100), 
        .jump_address({3'b000, jump_target}),
        .pc_out(pc_current)
    );

    // --- INSTRUCTION MEMORY ---
    instruction_memory im_unit (
        .address(pc_current),
        .instruction(instruction)
    );

    // --- CONTROL UNIT ---
    control_unit cu_unit (
        .opcode(opcode),
        .reg_write_en(reg_write_en),
        .mem_write_en(mem_write_en),
        .mem_read_en(mem_read_en),
        .mem_to_reg(mem_to_reg) 
    );

    // --- REGISTER FILE ---
    register_file rf_unit (
        .clk(clk),
        .reset(reset),
        .reg_write_en(reg_write_en),
        .read_reg1(rd),
        .read_reg2(rs),
        .write_reg(rd),
        .write_data(write_back_data), 
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    // --- ALU ---
    alu alu_unit (
        .a(read_data1),
        .b(read_data2),
        .opcode(opcode),
        .result(alu_result),
        .zero_flag(zero_flag)
    );

    // --- DATA MEMORY ---
    data_memory dm_unit (
        .clk(clk),
        .reset(reset),
        .mem_write_en(mem_write_en),
        .mem_read_en(mem_read_en),
        .address(alu_result),
        .write_data(read_data2),
        .read_data(mem_read_data)
    );

    assign write_back_data = (mem_to_reg) ? mem_read_data : alu_result;

endmodule