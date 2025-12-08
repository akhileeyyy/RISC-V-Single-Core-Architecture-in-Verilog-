module ALU_Control(
    input [6:0] op,
    input [2:0] funct3,
    input funct7,
    output reg [2:0] ALUControl
);
    always @(*) begin
        if (op == 7'b0000011 || op == 7'b0100011) 
            ALUControl = 3'b000; 
        else if (op == 7'b1100011) 
            ALUControl = 3'b001; 
        else if (op == 7'b0010011 || op == 7'b0110011) begin 
            case({funct7, funct3, op[5]}) 
                11'b00000010011: ALUControl = 3'b000; 
                11'b10000010011: ALUControl = 3'b001; 
                11'b00000110011: ALUControl = 3'b000; 
                default: begin
                    casex({funct7, funct3, op})
                        11'b00000x10011: ALUControl = 3'b000; 
                        11'b10000x10011: ALUControl = 3'b001; 
                        11'b01100x10011: ALUControl = 3'b011; 
                        11'b01110x10011: ALUControl = 3'b010; 
                        default: ALUControl = 3'b000;
                    endcase
                end
            endcase
        end else begin
            ALUControl = 3'b000;
        end
    end
endmodule