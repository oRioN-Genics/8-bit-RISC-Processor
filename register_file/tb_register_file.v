`include "register_file.v"

module tb_register_file;
    reg clk;
    reg reset;
    reg reg_write_en;
    reg [1:0] read_reg1;
    reg [1:0] read_reg2;
    reg [1:0] write_reg;
    reg [7:0] write_data;

    wire [7:0] read_data1;
    wire [7:0] read_data2;

    register_file uut (
        .clk(clk), 
        .reset(reset), 
        .reg_write_en(reg_write_en), 
        .read_reg1(read_reg1), 
        .read_reg2(read_reg2), 
        .write_reg(write_reg), 
        .write_data(write_data), 
        .read_data1(read_data1), 
        .read_data2(read_data2)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_register_file);

        clk = 0;
        reset = 1;
        reg_write_en = 0;
        read_reg1 = 0; 
        read_reg2 = 0;
        write_reg = 0;
        write_data = 0;

        $monitor("Time=%0t | WriteEn=%b | WR_Addr=%d Data=%h | RD1_Addr=%d Val=%h | RD2_Addr=%d Val=%h", 
                 $time, reg_write_en, write_reg, write_data, read_reg1, read_data1, read_reg2, read_data2);

        #10 reset = 0;
        $display("--- Reset Complete ---");

        #10;
        reg_write_en = 1;
        write_reg = 2'b01;      
        write_data = 8'hAA;     
        
        #10;
        write_reg = 2'b10;      
        write_data = 8'hBB;     

        #10;
        reg_write_en = 0;
        $display("--- Write Complete ---");

        #10;
        read_reg1 = 2'b01; 
        read_reg2 = 2'b10; 

        #10;
        
        reg_write_en = 1;
        write_reg = 2'b01;
        write_data = 8'hFF;
        #10;
        reg_write_en = 0;
        
        #10 $finish; 
    end

endmodule