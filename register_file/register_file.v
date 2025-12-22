module register_file(
    input wire clk,
    input wire reset,
    input wire reg_write_en,
    input wire[1:0] read_reg1,   // Source A address
    input wire[1:0] read_reg2,   // Source B address
    input wire[1:0] write_reg,   // Destination address
    input wire[7:0] write_data,  // Data to write
    output wire[7:0] read_data1, // Data out A
    output wire[7:0] read_data2  // Data out B
);

    //4 registers of 8 bits each
    reg [7:0] reg_array [3:0];
    integer i;

    // Reading 
    assign read_data1 = reg_array[read_reg1];
    assign read_data2 = reg_array[read_reg2];

    // Writing 
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            for (i = 0; i < 4; i = i + 1) begin
                reg_array[i] <= 8'b0;
            end
        end else if (reg_write_en) begin
            reg_array[write_reg] <= write_data;
        end
    end

endmodule