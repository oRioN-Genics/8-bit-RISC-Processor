`include "data_memory.v"

module tb_data_memory;

    reg clk;
    reg reset;
    reg mem_write_en;
    reg mem_read_en;
    reg [7:0] address;
    reg [7:0] write_data;
    wire [7:0] read_data;

    data_memory uut (
        .clk(clk), 
        .reset(reset), 
        .mem_write_en(mem_write_en), 
        .mem_read_en(mem_read_en), 
        .address(address), 
        .write_data(write_data), 
        .read_data(read_data)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_data_memory);        

        $monitor("Time=%0t | WR=%b RD=%b | Addr=%d | WriteVal=%h | ReadVal=%h", 
                 $time, mem_write_en, mem_read_en, address, write_data, read_data);

        reset = 1;
        mem_write_en = 0; mem_read_en = 0;
        address = 0; write_data = 0;

        #10 reset = 0;
        
        // STORE Operation (Write 0x55 to Address 8)
        #10;
        address = 8;
        write_data = 8'h55;
        mem_write_en = 1;  
        
        #10; // Wait for clock edge to write
        mem_write_en = 0;  // Disable Write

        // LOAD Operation (Read from Address 8)
        #10;
        address = 8;
        mem_read_en = 1;   // Enable Read
        
        #10;
        mem_read_en = 0;

        $finish;
    end

endmodule