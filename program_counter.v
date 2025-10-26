module ProgramCounter (
    input wire clk,
    input wire reset,
    input wire [7:0] pc_in,
    output reg [7:0] pc_out
);

always @(posedge clk or posedge reset) begin
    if (reset) 
        pc_out <= 8'b0;
    else begin
        pc_out <= pc_in;
    end
end

endmodule