//inst_oldpc_regs(input clk,rst,writeEn,input [31:0] pc,inst,output reg [31:0] oldpc,instOut);
module dataPath(input clk ,rst,input memWrite,adrSrc,irWrite,pcEn,regWrite,
input [1:0] aluSrcA,aluSrcB,resSrc,input [2:0] aluOp,immSrc,output zeroFlag,ltFlag,
output [31:0]instruction);
	wire [31:0] aluOutMux,pcOut,memoryIn,BRegOut,memoryOut,oldPc,MDR_Out,
		inA,inB,immOut,AOut,BOut,aluIn1,aluIn2,aluOut,aluRegOut;
   //memory(input clk,rst,writeEn,input [31:0] writeData,addr,output reg [31:0]readData);
	pcounter pc(clk,rst,pcEn,aluOutMux,pcOut);
	memoryMux mm(pcOut,aluOutMux,adrSrc,memoryIn);
	memory m(clk,rst,memWrite,BRegOut,memoryIn,memoryOut);
	inst_oldpc_regs ior( clk,rst,irWrite,pcOut,memoryOut, oldPc,instruction);
	MDR mdr( clk,rst,memoryOut,MDR_Out);
	register_file rf( clk,rst,instruction[19:15], instruction[24:20],
 		instruction[11:7],aluOutMux,regWrite,inA,inB);
	//module register_file(input clk,rst,input [4:0] read_addr1, read_addr2,
 	//write_addr,input[31:0] write_data,input write_enable,output reg [31:0] read_data1, read_data2);



	immExt ie( immSrc, instruction  ,immOut);
	A_reg ar(clk,rst,inA,AOut);
	B_reg br(clk,rst, inB,BOut);
	aluSrcAMux sa( pcOut,oldPc,AOut , aluSrcA,aluIn1);
	aluSrcBMux sb( BOut,immOut,4 , aluSrcB,aluIn2);
	alu a(aluIn1,aluIn2,aluOp, ltFlag,aluOut , zeroFlag);
	aluOut_reg aur( clk,rst,aluOut,aluRegOut);
	aluOutMux aom( aluRegOut,MDR_Out,aluOut ,immOut, resSrc,aluOutMux); 





endmodule