module Instruction_Memory(
    input [31:0] A,
    output reg [31:0] RD
);
    always @(*) begin
        case(A[31:2])
            0: RD = 32'h00500113; 
            1: RD = 32'h00A00193; 
            2: RD = 32'h00310233; 
            3: RD = 32'h00402223; 
            4: RD = 32'h00402283; 
            5: RD = 32'hFE520AE3; 
            6: RD = 32'h00000033; 
            default: RD = 32'h00000000;
        endcase
    end
endmodule