
module dataPath(input clk,rst,input[2:0]pcConditionD,ALUControlD, 
	input ALUSrcD,input [1:0] ResultSrcD,
	input[2:0] immSrcD,input RegWriteD,MemWriteD,output [31:0]InstrD);
	wire stallF,stallD,flushD,flushE;
	wire[1:0] ForwardBE,ForwardAE;
	
	wire zeroFlag,ltFlag;


	wire [31:0]ExtImmM,ExtImmW,ExtImmD,PCPlus4F,pcPlusImm,pcIn,PCF,PCE,PCPlus4W,
		RD1D,RD2D,RD1E,RD2E,InstrF,PCD,PCPlus4D,PCPlus4E,ExtImmE,ResultW,ALUResultM,
			SrcBE,SrcAE,WriteDataE,ALUResultE,WriteDataM,PCPlus4M,ReadDataM,ReadDataW,ALUResultW;
	wire [2:0] ALUControlE,pcConditionE;
	wire [4:0] Rs1D,Rs2D,RdD,RdE,Rs2E,Rs1E,RdW,RdM;
	wire RegWriteE,ALUSrcE,MemWriteE,RegWriteM,MemWriteM,RegWriteW;
	wire [1:0] pcSrcE,ResultSrcE,ResultSrcM,ResultSrcW;



	//stage If
	pcSrcMux pm(PCPlus4F,pcPlusImm,ALUResultE, pcSrcE,pcIn);
	//pcSrcMux pm(PCPlus4F,pcPlusImm,/*aluRes*/ALUResultE, pcSrcD,pcIn);
	pcounter pc( clk,rst,stallF,pcIn,PCF);
	addwith_4 a4(PCF,PCPlus4F);
	instructionMem inst(PCF, InstrF);
	//

	//IF->ID
	IF_ID_reg idr( clk,rst,stallD,flushD,InstrF,PCF,PCPlus4F,InstrD,PCD,PCPlus4D);

	//

	//stage ID
	assign Rs1D=InstrD[19:15];
	assign Rs2D= InstrD[24:20];
	assign RdD=InstrD[11:7];
	/*register_file(input clk,rst,input [4:0] read_addr1, read_addr2,
 write_addr,input[31:0] write_data,input write_enable,output reg [31:0] read_data1, read_data2);*/
	register_file rf(clk,rst,InstrD[19:15], InstrD[24:20],
 				RdW	,ResultW,RegWriteW,RD1D, RD2D);
	immExt ie(immSrcD,InstrD  ,ExtImmD);
	//
		
	//

	//
/*ID_Exe_reg(input clk,rst,flush,RegWriteD,MemWriteD,ALUSrcD,input [31:0]PCPlus4D,ExtImmD,PCD,RD1D,RD2D,
                    input[4:0]RdD,Rs2D,Rs1D,input[1:0] pcSrcD,ResultSrcD,input[2:0]pcConditionD,ALUControlD,*/
	//ID-> Exe
	ID_Exe_reg ier( clk,rst,flushE,RegWriteD,MemWriteD,ALUSrcD,PCPlus4D,ExtImmD,PCD,RD1D,RD2D,
                    RdD,Rs2D,Rs1D, ResultSrcD,pcConditionD,ALUControlD,pcConditionE, ALUControlE,RegWriteE,MemWriteE,ALUSrcE,
                        ResultSrcE, RdE,Rs2E,Rs1E,PCPlus4E,ExtImmE,PCE,RD1E,RD2E);
	//
	
	//Exe stage

	ForwardAEMux fam( RD1E,ResultW,ALUResultM,ForwardAE, SrcAE);
	ForwardBEMux fbm( RD2E,ResultW,ALUResultM,ForwardBE, WriteDataE);
	aluIn2Mux am(WriteDataE,ExtImmE,ALUSrcE,SrcBE);
	adder ad(ExtImmE,PCE,pcPlusImm);
	alu a(SrcAE,SrcBE,ALUControlE, ltFlag,ALUResultE, zeroFlag);
	//

	// Exe->Mem
	/*Exe_Mem_reg(input clk,rst,RegWriteE,MemWriteE,input[1:0]ResultSrcE,input[31:0]ExtImmE,ALUResultE,WriteDataE,
                    PCPlus4E,input [4:0]RdE,output reg RegWriteM,MemWriteM,output reg [1:0]ResultSrcM,
                        output reg[31:0]ExtImmM,ALUResultM,WriteDataM,PCPlus4M,output reg [4:0]RdM);*/
		Exe_Mem_reg emr( clk,rst,RegWriteE,MemWriteE,ResultSrcE,ExtImmE,ALUResultE,WriteDataE,
                    PCPlus4E,RdE, RegWriteM,MemWriteM,ResultSrcM,ExtImmM,ALUResultM,WriteDataM,PCPlus4M,RdM);
	//

	//Mem stage
	data_memory dm(clk,rst,ALUResultM, WriteDataM,MemWriteM, ReadDataM );

	//

	//Mem-> Wb
	/*Mem_Wb_reg(input clk,rst,RegWriteM,input [1:0]ResultSrcM,input[31:0]ExtImmM,ALUResultM,ReadDataM,
                    PCPlus4M,input[4:0]RdM,output reg RegWriteW,output reg [1:0]ResultSrcW,
                        output reg[31:0]ExtImmW,ALUResultW,ReadDataW,PCPlus4W,output reg[4:0]RdW);*/
		Mem_Wb_reg mwr( clk,rst,RegWriteM,ResultSrcM,ExtImmM,ALUResultM,ReadDataM,
                    PCPlus4M,RdM,RegWriteW,ResultSrcW,ExtImmW,ALUResultW,ReadDataW,PCPlus4W,RdW);
	//

	//Wb stage

		writeDataRF_mux wm(ALUResultW,ReadDataW,PCPlus4W,ExtImmW ,ResultSrcW,ResultW);
	//

	 HazardUnit h(
     Rs1D, Rs2D, RdE, RdM, RdW, Rs1E, Rs2E,
     pcSrcE,
     RegWriteM, RegWriteW, ResultSrcE[0],
     ForwardAE, ForwardBE,
    stallF, stallD, flushD, flushE
);
	//adder ad(immOut,PCF,pcPlusImm);
	//aluIn2Mux am(RD2D,immOut,aluSrc,aluin2);
	//alu a(RD1D,aluin2,aluFunc, ltFlag,ResultW, zeroFlag);
	//data_memory dm(clk,rst,aluRes, RD2D, dataMemWen, dataMemOut );
	 //writeDataRF_mux wm(aluRes,dataMemOut,PCPlus4F,immOut ,WDRFS,RFWriteData);

	 //HazardUnit hz(Rs1D, Rs2D, RdE, RdM, RdW, Rs2E, Rs1E,
       //           pcSrcE, ResultSrcE[0],RegWriteW ,
         //        RegWriteM, stallF, stallD, flushD,
           //      flushE, ForwardAE,  ForwardBE);

	 /*hazardUnit hz( RegWriteM, RegWriteW , RdM , RdW , Rs1E , Rs2E , ForwardAE , ForwardBE , stallF ,
	 stallD , flushD , flushE , ResultSrcE[0] , Rs1D , Rs2D , RdE ,pcSrcE );*/
	
		branch_logic bl(pcConditionE, zeroFlag,ltFlag, pcSrcE);
endmodule