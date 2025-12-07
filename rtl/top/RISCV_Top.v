module RISCV_Top(
    input clk,
    input reset,
    input Retry_Op, 
    output [31:0] ALUResult_out, 
    output [31:0] WriteData_out
    );

    wire [31:0] PC, NextPC, PCPlus4, PCTarget;
    wire [31:0] Instr, RD1, RD2, ImmExt, SrcA, SrcB, ALUResult, ReadData, Result;
    wire Zero, RegWrite, ALUSrc, MemWrite, ResultSrc, PCSrc;
    wire [1:0] ImmSrc;
    wire [2:0] ALUControl;
    
    
    wire [31:0] PC_Next_Final = (Retry_Op) ? PC : NextPC; 

    Program_Counter PC_Reg (
        .clk(clk), .reset(reset),
        .NextPC(PC_Next_Final), 
        .PC(PC)
    );

    Instruction_Memory IMem (.A(PC), .RD(Instr));
    
    assign PCPlus4 = PC + 4;
    assign NextPC = (PCSrc) ? PCTarget : PCPlus4;

    

    Reg_File RF (
        .clk(clk), .WE3(RegWrite), 
        .A1(Instr[19:15]), .A2(Instr[24:20]), .A3(Instr[11:7]), .WD3(Result),
        .RD1(RD1), .RD2(RD2)
    );

    Extend Ext (.instruction(Instr[31:7]), .ImmSrc(ImmSrc), .ImmExt(ImmExt));

    Control_Unit Controller (
        .opcode(Instr[6:0]), .funct3(Instr[14:12]), .funct7(Instr[30]), .Zero(Zero),
        .RegWrite(RegWrite), .ImmSrc(ImmSrc), .ALUSrc(ALUSrc), 
        .MemWrite(MemWrite), .ResultSrc(ResultSrc), .PCSrc(PCSrc)
    );

    ALU_Control ALU_Decoder (
        .op(Instr[6:0]), .funct3(Instr[14:12]), .funct7(Instr[30]), 
        .ALUControl(ALUControl)
    );


    assign PCTarget = PC + ImmExt;
    assign SrcA = RD1;
    
    ALU_Source_Mux SrcBMux (.RD2(RD2), .ImmExt(ImmExt), .ALUSrc(ALUSrc), .SrcB(SrcB));

    ALU MainALU (
        .SrcA(SrcA), .SrcB(SrcB), .ALUControl(ALUControl), 
        .zero(Zero), .ALUResult(ALUResult)
    );

    wire MemWrite_Safe = MemWrite && (!Retry_Op);

    Data_Mem DMem (
        .clk(clk), .WE(MemWrite_Safe), 
        .A(ALUResult), .WD(RD2), .RD(ReadData)
    );

    assign Result = (ResultSrc) ? ReadData : ALUResult;

    assign ALUResult_out = ALUResult;
    assign WriteData_out = RD2;


endmodule
