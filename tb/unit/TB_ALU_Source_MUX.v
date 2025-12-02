
module TB_ALU_Source_MUX(

    );
reg RD2, ImmExt, ALUSrc;
wire SrcB;

ALU_Source_Mux alusourcemod (RD2,ImmExt,ALUSrc,SrcB);

initial begin
RD2 =1'b0;
ImmExt=1'b1;
ALUSrc=1'b0;
#5 RD2 =1'b0;ImmExt=1'b1;ALUSrc=1'b1;
end
endmodule
