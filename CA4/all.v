module all(input clk,rst);
wire [2:0] ALUControlD,immSrcD;
wire [1:0]  ResultSrcD, pcSrcD;
wire ALUSrcD,RegWriteD,MemWriteD;
wire [31:0]InstrD;
wire[2:0] pcConditionD;
//wire stallF,stallD,flushD,flushE;

dataPath dp( clk,rst,pcConditionD,ALUControlD,ALUSrcD,ResultSrcD
	,immSrcD,RegWriteD,MemWriteD,InstrD);
/*dataPath(input clk,rst,input[2:0]ALUControlD, 
	input ALUSrcD,input [1:0] ResultSrcD,
	input[2:0] immSrcD,input RegWriteD,MemWriteD,output [31:0]InstrD);*/

/*mainDecoder(input [6:0] opcode,func7,input [2:0]func3,output reg [1:0] WDRFS,output reg[2:0] immSrc,
output reg rWrite,memWrite,aluSrc,output reg [2:0] aluFunc,output reg [2:0] pcCondition);*/
mainDecoder c(InstrD[6:0],InstrD[31:25],InstrD[14:12], ResultSrcD,immSrcD,
RegWriteD,MemWriteD,ALUSrcD, ALUControlD,pcConditionD);







endmodule