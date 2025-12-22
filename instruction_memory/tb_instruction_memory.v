`include "instruction_memory.v"

module tb_instruction_memory;

    reg [7:0] test_addr;      
    wire [7:0] test_data;    

    instruction_memory uut (
        .address(test_addr), 
        .instruction(test_data)
    );

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_instruction_memory);

        $monitor("Time=%0t | Address=%h | Instruction=%b", $time, test_addr, test_data);
        
        //loop through the first 5 addresses
        test_addr = 0;
        repeat(5) begin
            #10; 
            test_addr = test_addr + 1;
        end
        
        $finish;
    end

endmodule