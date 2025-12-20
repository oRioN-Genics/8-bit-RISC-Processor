module DataMemory (
    input wire clk,
    input wire reset,
    input wire mem_we,
    input wire mem_re,
    input wire [7:0] addr,
    input wire [7:0] wdata,
    output reg [7:0] rdata
)

    reg [7:0] mem [0:255];
    integer i;

    initial begin
        $readmemh("data.hex", mem);
    end

    always @(*) begin
        if (mem_re) begin
            rdata = mem[addr]
        end
        else 
            rdata = 8'd0;
    end

    always @(posedge clk) begin
        if (reset) begin
            for (i = 0, i < 256, i = i + 1) mem[i] <= 8'd0;
        end 
        else if (mem_we) begin
            mem[addr] <= wdata;
        end
    end

endmodule