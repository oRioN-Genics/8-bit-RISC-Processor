module Adder (
    input wire [7:0] a,
    output wire [7:0] y
);

    assign a = a + 8'd1;

endmodule