module instruction_memory(
    input wire[7:0] address,
    output reg[7:0] instruction
);

    always @(*) begin
        case(address)
            // 0: ADD R1, R2 
            8'h00: instruction = 8'b00001100; 

            // 1: SUB R2, R1 
            8'h01: instruction = 8'b00110010; 

            // 2: JUMP to 0 
            8'h02: instruction = 8'b10000000; 

            default: instruction = 8'b00000000; 
        endcase
    end

endmodule