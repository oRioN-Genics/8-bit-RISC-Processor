module data_memory(
    input wire clk,
    input wire reset, 
    input wire mem_write_en,
    input wire mem_read_en,
    input wire[7:0] address,    // Address to read/write
    input wire[7:0] write_data, // Data to save
    output reg[7:0] read_data   // Data found
);

    reg [7:0] memory_array [255:0];
    integer i;

    // Writing
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            for (i=0; i<256; i=i+1) memory_array[i] <= 8'b0;
        end else if (mem_write_en) begin
            memory_array[address] <= write_data;
        end
    end

    // Reading
    always @(*) begin
        if (mem_read_en) begin
            read_data = memory_array[address];
        end else begin
            read_data = 8'b00000000;
        end
    end

endmodule