module program_counter(
    input wire clk,
    input wire reset,
    input wire jump,
    input wire[7:0] jump_address,
    output reg[7:0] pc_out
);
    always @(posedge clk or posedge reset) begin
        if(reset) begin
            pc_out <= 8'b00000000;
        end else if(jump) begin
            pc_out <= jump_address;
        end else begin
            pc_out <= pc_out + 1;
        end
    end
endmodule