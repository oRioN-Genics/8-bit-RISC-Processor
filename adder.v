module Adder #(parameter N = 8, parameter INC = 1) (
    input wire [N-1:0] pc_out,
    output wire [N-1:0] adder_out
);

assign adder_out = pc_out + INC;

endmodule