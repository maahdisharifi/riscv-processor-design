module all(input clk,rst);
	wire memWrite ,adrSrc,pcEn,regWrite,zeroFlag,ltFlag,irWrite;
	wire [1:0] aluSrcA,aluSrcB,resSrc;
	wire [2:0] aluOp,immSrc;
	wire [31:0] instruction;

	dataPath dp(clk ,rst, memWrite,adrSrc,irWrite,pcEn,regWrite,
		aluSrcA,aluSrcB,resSrc,aluOp,immSrc, zeroFlag,ltFlag,instruction);
	
//instruction[6:0],instruction[31:25],instruction[14:12]
	controller C(clk,rst,zeroFlag,ltFlag,instruction[14:12],instruction[6:0],instruction[31:25], memWrite,adrSrc,irWrite,pcEn,regWrite,
			 aluSrcA,aluSrcB,resSrc, aluOp,immSrc);




endmodule
