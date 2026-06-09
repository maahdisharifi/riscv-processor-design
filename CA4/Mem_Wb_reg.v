module Mem_Wb_reg(input clk,rst,RegWriteM,input [1:0]ResultSrcM,input[31:0]ExtImmM,ALUResultM,ReadDataM,
                    PCPlus4M,input[4:0]RdM,output reg RegWriteW,output reg [1:0]ResultSrcW,
                        output reg[31:0]ExtImmW,ALUResultW,ReadDataW,PCPlus4W,output reg[4:0]RdW);

    always@(posedge clk,posedge rst)begin
        if(rst)begin
            {ExtImmW,RegWriteW,ResultSrcW,ALUResultW,ReadDataW,PCPlus4W,RdW}=0;
        end
        else begin
           ExtImmW<=ExtImmM; RegWriteW<=RegWriteM;ResultSrcW<=ResultSrcM;ALUResultW<=ALUResultM;
                ReadDataW<=ReadDataM;PCPlus4W<=PCPlus4M;RdW<=RdM;

        end




    end



endmodule
