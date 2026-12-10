module RISCV_tb;

    reg clk;
    reg reset;
    reg Retry_Op;

    wire [31:0] ALUResult_out;
    wire [31:0] WriteData_out;

    RISCV_Top uut (
        .clk(clk),
        .reset(reset),
        .Retry_Op(Retry_Op),
        .ALUResult_out(ALUResult_out),
        .WriteData_out(WriteData_out)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        Retry_Op = 0;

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
