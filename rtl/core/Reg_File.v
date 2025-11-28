module Reg_File(
    input WE3, clk,
    input [4:0] A1, A2, A3,
    input [31:0] WD3,
    output reg [31:0] RD1, RD2
);
    reg [31:0] register_file[31:0];
    
    // Initialize x0 to 0
    initial register_file[0] = 32'b0;

    always@(posedge clk)
        if (WE3 && A3 != 0) // Ensure x0 is never written
            register_file[A3] <= WD3;
    
    always@(*) begin
        RD1 = (A1==5'b0) ? 32'b0 : register_file[A1];
        RD2 = (A2==5'b0) ? 32'b0 : register_file[A2];
    end
endmodule