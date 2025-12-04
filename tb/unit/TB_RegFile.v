
module TB_RegFile(

    );
reg WE3, clk;
reg [4:0] A1;
reg [4:0] A2;
reg [4:0] A3;
reg [31:0] WD3;
wire [31:0] RD1; 
wire [31:0] RD2;

Reg_File Regf(WE3,clk,A1,A2,A3,WD3,RD1,RD2);

initial begin
clk = 1'b1;
forever begin
#5 clk = ~(clk);
end
end

initial begin
WE3 = 1'b0; A1 = 5'b00000; A2 = 5'b00000; A3 = 5'b00000;
#10 WE3 = 1'b0; A1 = 5'b00001; A2 = 5'b00001; A3 = 5'b00000;
#10 WE3 = 1'b1; A1 = 5'b00010; A2 = 5'b00000; A3 = 5'b00001;
end
endmodule