module Exe_Mem_reg(input clk,rst,RegWriteE,MemWriteE,input[1:0]ResultSrcE,input[31:0]ExtImmE,ALUResultE,WriteDataE,
                    PCPlus4E,input [4:0]RdE,output reg RegWriteM,MemWriteM,output reg [1:0]ResultSrcM,
                        output reg[31:0]ExtImmM,ALUResultM,WriteDataM,PCPlus4M,output reg [4:0]RdM);

    always@(posedge clk,posedge rst)begin
        if(rst)begin
            {ExtImmM,RegWriteM,MemWriteM,ResultSrcM,ALUResultM,WriteDataM,PCPlus4M,RdM}=0;

        end

        else begin
            ExtImmM<=ExtImmE;RegWriteM<=RegWriteE;MemWriteM<=MemWriteE;ResultSrcM<=ResultSrcE;ALUResultM<=ALUResultE;
                WriteDataM<=WriteDataE;PCPlus4M<=PCPlus4E;RdM<=RdE;

        end





    end





endmodule
