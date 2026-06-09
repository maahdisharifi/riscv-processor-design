module all(input clk,rst);
wire [2:0] aluFunc,immSrc;
wire [1:0] pcSrc, WDRFS;
wire aluSrc,rfwen,dataMemWen,zeroFlag,ltFlag;
wire [31:0]instruction;

dataPath dp( clk,rst,aluFunc, pcSrc,aluSrc, WDRFS,
immSrc,rfwen,dataMemWen, zeroFlag,ltFlag,instruction);

mainDecoder c(zeroFlag,ltFlag,instruction[6:0],instruction[31:25],instruction[14:12], WDRFS, pcSrc,immSrc,
rfwen,dataMemWen,aluSrc, aluFunc);






endmodule