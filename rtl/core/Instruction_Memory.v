module Instruction_Memory(
    input [31:0] A,
    output [31:0] RD
);
    reg [31:0] ROM [63:0];

    initial begin
        
        ROM[0] = 32'h00500113; // ADDI x2, x0, 5
        ROM[1] = 32'h00A00193; // ADDI x3, x0, 10
        ROM[2] = 32'h00310233; // ADD x4, x2, x3
        ROM[3] = 32'h00402223; // SW x4, 4(x0) (Offset 4)
        ROM[4] = 32'h00402283; // LW x5, 4(x0)
        ROM[5] = 32'hFE520AE3; // BEQ x4, x5, -8 (Branch)
        ROM[6] = 32'h00000033; // NOP (ADD x0, x0, x0)
        // Fill rest with 0
    end

    assign RD = ROM[A[31:2]]; // Word aligned address

endmodule
