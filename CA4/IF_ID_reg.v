module IF_ID_reg(input clk,rst,stall,flush,input[31:0]InstrF,PCF,PCPlus4F,output reg[31:0]InstrD,PCD,PCPlus4D);

    always@(posedge clk,posedge rst)begin
            if(rst || flush)begin
                {InstrD,PCD,PCPlus4D}=0;
            end
            else if(stall)begin
                InstrD<=InstrD;PCD<=PCD;PCPlus4D<=PCPlus4D;


            end
            else begin
                InstrD<=InstrF;PCD<=PCF;PCPlus4D<=PCPlus4F;
            end





    end





endmodule
