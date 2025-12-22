module instruction_memory(
    input wire[7:0] address,
    output reg[7:0] instruction
);

    always @(*) begin
        case(address)
            // 0: ADD R1, R2 
            8'h00: instruction = {3'b000, 2'b01, 2'b10, 1'b0}; 

            // 1: SUB R2, R1 
            8'h01: instruction = {3'b001, 2'b10, 2'b01, 1'b0}; 

            // 2: STORE R0, [R0+R1]  => mem[R0+R1] = R0
            8'h02: instruction = {3'b011, 2'b00, 2'b01, 1'b0};

            // 3: LOAD R0, [R0+R1]   => R0 = mem[R0+R1]
            8'h03: instruction = {3'b010, 2'b00, 2'b01, 1'b0};

            // 4: JUMP to 0 
            8'h04: instruction = {3'b100, 5'b0}; 

            default: instruction = 8'b00000000; 
        endcase
    end

endmodule