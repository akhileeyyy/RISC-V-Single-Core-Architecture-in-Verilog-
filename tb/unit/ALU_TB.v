module ALU_TB(

    );
    reg [31:0] SrcA, SrcB;
    reg [2:0] ALUControl;
    wire zero;
    wire [31:0] ALUResult;

ALU alumod(SrcA,SrcB,ALUControl,zero,ALUResult);

initial begin
SrcA = 32'h00000000;SrcB = 32'h00000000;ALUControl = 3'b000;
#5 SrcA = 32'h00000001;SrcB = 32'h00000010;ALUControl = 3'b001;
#5 SrcA = 32'h00000001;SrcB = 32'h00000010;ALUControl = 3'b010;
#5 SrcA = 32'h00000011;SrcB = 32'h00000010;ALUControl = 3'b011;
end
endmodule
