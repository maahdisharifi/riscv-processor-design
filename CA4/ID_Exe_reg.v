
module ID_Exe_reg(input clk,rst,flush,RegWriteD,MemWriteD,ALUSrcD,input [31:0]PCPlus4D,ExtImmD,PCD,RD1D,RD2D,
                    input[4:0]RdD,Rs2D,Rs1D,input[1:0] ResultSrcD,input[2:0]pcConditionD,ALUControlD,
                        output reg [2:0]pcConditionE, ALUControlE,output reg RegWriteE,MemWriteE,ALUSrcE,output reg[1:0]
                            ResultSrcE,output reg[4:0] RdE,Rs2E,Rs1E,output reg [31:0]PCPlus4E,ExtImmE,PCE,RD1E,RD2E);

    always@(posedge clk,posedge rst)begin
       
        if(rst || flush)begin
            { pcConditionE,ALUControlE, RegWriteE,MemWriteE,ALUSrcE,ResultSrcE, RdE,Rs2E,Rs1E,PCPlus4E,
                ExtImmE,PCE,RD1E,RD2E}=0;
        end
        else begin
            pcConditionE<=pcConditionD;ALUControlE<=ALUControlD; RegWriteE<=RegWriteD; MemWriteE<=MemWriteD;ALUSrcE<=ALUSrcD;
                ResultSrcE<=ResultSrcD;RdE<=RdD;Rs2E<=Rs2D;Rs1E<=Rs1D;PCPlus4E<=PCPlus4D;
                    ExtImmE<=ExtImmD;PCE<=PCD;RD1E<=RD1D;RD2E<=RD2D;
        end






    end








endmodule