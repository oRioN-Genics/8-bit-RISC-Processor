module control_unit(
    input wire[2:0] opcode,      
    output reg reg_write_en,     
    output reg mem_write_en,    
    output reg mem_read_en,      
    output reg mem_to_reg    
);

    always @(*) begin
        reg_write_en = 0;
        mem_write_en = 0;
        mem_read_en  = 0;
        mem_to_reg   = 0;

        case(opcode)
            3'b000: begin // ADD
                reg_write_en = 1; 
                mem_to_reg   = 0; // From ALU
            end
            
            3'b001: begin // SUB
                reg_write_en = 1;
                mem_to_reg   = 0; // From ALU
            end

            3'b010: begin // LOAD
                reg_write_en = 1; // We are saving to a register
                mem_read_en  = 1; // Read from RAM
                mem_to_reg   = 1; // Choose Memory data, not ALU
            end

            3'b011: begin // STORE
                mem_write_en = 1; // Write to RAM
                reg_write_en = 0; // Do NOT update registers
            end
            
            default: begin
                reg_write_en = 0;
                mem_write_en = 0;
            end
        endcase
    end

endmodule