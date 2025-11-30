module Control_Unit(
    input [6:0] opcode,
    input [2:0] funct3, 
    input funct7,
    input Zero,         

    output reg RegWrite,
    output reg [1:0] ImmSrc,
    output reg ALUSrc,
    output reg MemWrite,
    output reg ResultSrc, 
    output reg PCSrc
);

    always @(*) begin
        
        RegWrite = 0; ImmSrc = 0; ALUSrc = 0; MemWrite = 0; ResultSrc = 0; PCSrc = 0;

        case (opcode)
            // R-type
            7'b0110011: begin
                RegWrite = 1; ALUSrc = 0; MemWrite = 0; ResultSrc = 0; PCSrc = 0; ImmSrc = 2'bxx;
            end
            // I-type (ADDI)
            7'b0010011: begin
                RegWrite = 1; ImmSrc = 2'b00; ALUSrc = 1; MemWrite = 0; ResultSrc = 0; PCSrc = 0;
            end
            // Load (LW)
            7'b0000011: begin
                RegWrite = 1; ImmSrc = 2'b00; ALUSrc = 1; MemWrite = 0; ResultSrc = 1; PCSrc = 0;
            end
            // Store (SW)
            7'b0100011: begin
                RegWrite = 0; ImmSrc = 2'b01; ALUSrc = 1; MemWrite = 1; PCSrc = 0;
            end
            // Branch (BEQ)
            7'b1100011: begin
                RegWrite = 0; ImmSrc = 2'b10; ALUSrc = 0; MemWrite = 0; PCSrc = Zero; 
            end
        endcase
    end
endmodule