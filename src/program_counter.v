module ProgramCounter (
    input wire clk,
    input wire reset,
    input wire pc_we,
    input wire [7:0] pc_next,
    output reg [7:0] pc
);

    always @(posedge clk) begin
        if (reset) begin
            pc <= 8'b0;
        end
        else if (pc_we) begin
            pc <= pc_next;
        end
    end

endmodule