module alu(
    input wire[7:0] a,          
    input wire[7:0] b,        
    input wire[2:0] opcode,     
    output reg[7:0] result,     
    output wire zero_flag     
);

    always @(*) begin
        case(opcode)
            3'b000: result = a + b; 
            3'b001: result = a - b;
            3'b010: result = a + b; 
            3'b011: result = a + b;
            default: result = 8'b0;
        endcase
    end

    assign zero_flag = (result == 8'b0) ? 1'b1 : 1'b0;
    
endmodule