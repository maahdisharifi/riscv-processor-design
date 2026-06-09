module dataPath(input clk,rst,input[2:0]aluFunc,input[1:0] pcSrc,input aluSrc,input [1:0] WDRFS,
input[2:0] immSrc,input rfwen,dataMemWen,output zeroFlag,ltFlag,output [31:0]instruction);
wire [31:0]dataMemOut,aluin2,immOut,pcPlus4,pcPlusImm,aluRes,pcIn,pcOut,
RFWriteData,rfout1,rfout2;
	pcSrcMux pm(pcPlus4,pcPlusImm,aluRes, pcSrc,pcIn);
	pcounter pc( clk,rst,pcIn,pcOut);
	addwith_4 a4(pcOut,pcPlus4);
	instructionMem inst(pcOut, instruction);
	register_file rf(clk,rst,instruction[19:15], instruction[24:20],
 	instruction[11:7],RFWriteData,rfwen,rfout1, rfout2);
	immExt ie(immSrc,instruction  , immOut);
	adder ad(immOut,pcOut,pcPlusImm);
	aluIn2Mux am(rfout2,immOut,aluSrc,aluin2);
	alu a(rfout1,aluin2,aluFunc, ltFlag,aluRes, zeroFlag);
	data_memory dm(clk,rst,aluRes, rfout2, dataMemWen, dataMemOut );
	 writeDataRF_mux wm(aluRes,dataMemOut,pcPlus4,immOut ,WDRFS,RFWriteData);


endmodule