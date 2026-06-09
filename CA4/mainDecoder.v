module mainDecoder(input [6:0] opcode,func7,input [2:0]func3,output reg [1:0] WDRFS,output reg[2:0] immSrc,
output reg rWrite,memWrite,aluSrc,output reg [2:0] aluFunc,output reg [2:0] pcCondition);
	// 0 >pc0 1>jupm 2 >jupmr 3> beq 4> bne 5 >bge 6>blt
	always@(*)begin
		{aluSrc,pcCondition,WDRFS,immSrc,rWrite,memWrite,aluFunc}= 0;
		if(opcode==7'b0110011)begin//r type
			 aluSrc=0; WDRFS=0;immSrc=3'bx;rWrite=1;memWrite=0;
			
			if(func3==3'b000&& func7==7'b0000000)
				aluFunc=0;//add

			else if(func3==3'b000 && func7==7'b0100000)
				aluFunc=1;//sub

			else if(func3==3'b111 && func7==7'b0000000)
				aluFunc=2;//and

			else if(func3==3'b110 && func7==7'b0000000)
				aluFunc=3;//or

			else if(func3==3'b010 && func7==7'b0000000)
				aluFunc=4;//slt

			else if(func3==3'b011 && func7==7'b0000000)
				aluFunc=6;//sltu
			//2 2 2 3 1 1
		end
		else if(opcode==7'b0010011)begin//i type
			aluSrc=1; WDRFS=0;immSrc=0;rWrite=1;memWrite=0;
			
			if(func3==3'b000)
				aluFunc=0;//addi
			else if(func3==3'b100)
				aluFunc=5;//xori
			else if(func3==3'b110)
				aluFunc=3;//ori
			else if(func3==3'b010)
				aluFunc=4;//slti
			else if(func3==3'b011)
				aluFunc=6;//sltiu
			
		end
		else if (opcode==7'b0000011)begin//load instructions
			aluSrc=1; WDRFS=1;immSrc=0;rWrite=1;memWrite=0;
			if(func3==3'b010)
				aluFunc=0;//lw
		
			
		end
		else if(opcode==7'b1100111)begin//jalr instruction
			pcCondition=2;
			aluSrc=1; WDRFS=2;immSrc=0;rWrite=1;memWrite=0;
			if(func3==3'b00)
				aluFunc=0;
		end
	
		else if(opcode==7'b0100011)begin//s type
			aluSrc=1; WDRFS=2'bxx;immSrc=2;rWrite=0;memWrite=1;
			aluFunc=0;
		end
		// 0 >pc0 1>jupm 2 >jupmr 3> beq 4> bne 5 >bge 6>blt
		else if(opcode==7'b1101111)begin//j type
			pcCondition=1;
			aluSrc=1; WDRFS=2;immSrc=1;rWrite=1;memWrite=0;
			aluFunc=0;
		end
		else if(opcode==7'b1100011)begin//b type
			
			aluSrc=0;immSrc=3;rWrite=0;memWrite=0;WDRFS=2'bxx;
			if(func3==3'b000)begin//beq
				pcCondition=3;
				//pcSrc=zeroFlag?1:0;
				aluFunc=1;
			end
			else if(func3==3'b001)begin//bne
				pcCondition=4;
				//pcSrc=zeroFlag?0:1;
				aluFunc=1;
			end
			else if(func3==3'b100)begin//blt
				pcCondition=6;
				//pcSrc=ltFlag?1:0;
				aluFunc=4;
			end
			else if(func3==3'b101)begin//bge
				pcCondition=5;
				//pcSrc=ltFlag?0:1;
				aluFunc=4;
			end
			

		end
		else if(opcode==7'b0110111)begin//u type 0110111
			aluSrc=1'bx;immSrc=4;rWrite=1;memWrite=0;WDRFS=3;
			aluFunc=0;
		end


	









	end





endmodule
