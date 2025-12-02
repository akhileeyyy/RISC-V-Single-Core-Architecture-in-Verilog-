module TB_ALU_Control(

    );
    reg [6:0] op;
    reg [2:0] funct3;
    reg funct7;
    wire [2:0] ALUControl;
    
ALU_Control alucontrolmod (op,funct3,funct7,ALUControl);

initial begin
op = 7'b0110011; funct3 = 3'b000; funct7 = 1'b0;
#5 op = 7'b0110011; funct3 = 3'b000; funct7 = 1'b1;
#5 op = 7'b0110011; funct3 = 3'b111; funct7 = 1'b0;
#5 op = 7'b0010011; funct3 = 3'b110; funct7 = 1'b0;
#5 op = 7'b0100011; funct3 = 3'b110; funct7 = 1'b0;
#5 op = 7'b1100011; funct3 = 3'b110; funct7 = 1'b0;
end

endmodule
