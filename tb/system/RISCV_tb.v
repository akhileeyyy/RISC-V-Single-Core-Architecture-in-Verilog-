module RISCV_tb;

    // Inputs
    reg clk;
    reg reset;

    // Outputs
    wire [31:0] ALUResult_out;
    wire [31:0] WriteData_out;

    RISCV_Top uut (
        .clk(clk), 
        .reset(reset), 
        .ALUResult_out(ALUResult_out), 
        .WriteData_out(WriteData_out)
    );

    always #5 clk = ~clk; // 10ns period

    initial begin

        clk = 0;
        reset = 1;


        #10;
        reset = 0;

        
        #200;
        $finish;
    end

    initial begin
        $monitor("Time=%t | PC=%h | ALUResult=%d | WriteData=%d", 
                 $time, uut.PC, ALUResult_out, WriteData_out);
    end
      

endmodule
