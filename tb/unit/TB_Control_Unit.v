module TB_Control_Unit(

    );
    reg [6:0] op;
    reg [14:12] funct3;
    reg funct7;

    // Outputs
    wire RegWrite;
    wire [1:0] ImmSrc;
    wire ALUSrc;
    wire MemWrite;
    wire ResultSrc; 
    wire PCSrc;

Control_Unit controlunitmod (op,funct3,funct7,RegWrite,ImmSrc,ALUSrc,MemWrite,ResultSrc,PCSrc);

initial begin 
op = 7'b0110011; funct3 = 3'b000; funct7 = 1'b0;
#5 op = 7'b0110011; funct3 = 3'b000; funct7 = 1'b1;
#5 op = 7'b0110011; funct3 = 3'b111; funct7 = 1'b0;
#5 op = 7'b0010011; funct3 = 3'b110; funct7 = 1'b0;
#5 op = 7'b0100011; funct3 = 3'b110; funct7 = 1'b0;
#5 op = 7'b1100011; funct3 = 3'b110; funct7 = 1'b0;
end
endmodule
