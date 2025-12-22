`include "cpu.v"

module tb_cpu;
    reg clk;
    reg reset;

    cpu uut (
        .clk(clk), 
        .reset(reset)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_cpu);
        $dumpvars(0, uut.rf_unit.reg_array[0]); 
        $dumpvars(0, uut.rf_unit.reg_array[1]); 
        $dumpvars(0, uut.rf_unit.reg_array[2]); 
        $dumpvars(0, uut.rf_unit.reg_array[3]);

        reset = 1;
        #10;

        reset = 0; 
        
        uut.rf_unit.reg_array[1] = 8'd10; // R1 starts with 10
        uut.rf_unit.reg_array[2] = 8'd5;  // R2 starts with 5
        
        $display("R1 starts at 10. R2 starts at 5.");
        
        $monitor("Time=%0t | PC=%d | Opcode=%b | R1=%d | R2=%d | ALU_Out=%d", 
                 $time, uut.pc_current, uut.opcode, 
                 uut.rf_unit.reg_array[1], uut.rf_unit.reg_array[2], uut.alu_result);

        #100;
        
        $finish;
    end

endmodule