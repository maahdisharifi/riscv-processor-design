 module mainDecoder(input zeroFlag,ltFlag,input [6:0] opcode,func7,input [2:0]func3,output reg [1:0] WDRFS, pcSrc,output reg[2:0] immSrc,
output reg rWrite,memWrite,aluSrc,output reg [2:0] aluFunc);

	always@(*)begin
		{aluSrc,WDRFS,pcSrc,immSrc,rWrite,memWrite,aluFunc}= 0;
		if(opcode==7'b0110011)begin//r type
			 aluSrc=0; WDRFS=0;pcSrc=0;immSrc=3'bx;rWrite=1;memWrite=0;
			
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
			aluSrc=1; WDRFS=0;pcSrc=0;immSrc=0;rWrite=1;memWrite=0;
			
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
			aluSrc=1; WDRFS=1;pcSrc=0;immSrc=0;rWrite=1;memWrite=0;
			if(func3==3'b010)
				aluFunc=0;//lw
		
			
		end
		else if(opcode==7'b1100111)begin//jalr instruction
			aluSrc=1; WDRFS=2;pcSrc=2;immSrc=0;rWrite=1;memWrite=0;
			if(func3==3'b00)
				aluFunc=0;
		end
	
		else if(opcode==7'b0100011)begin//s type
			aluSrc=1; WDRFS=2'bxx;pcSrc=0;immSrc=2;rWrite=0;memWrite=1;
			aluFunc=0;
		end
		else if(opcode==7'b1101111)begin//j type
			aluSrc=1; WDRFS=2;pcSrc=1;immSrc=1;rWrite=1;memWrite=0;
			aluFunc=0;
		end
		else if(opcode==7'b1100011)begin//b type
			aluSrc=0;immSrc=3;rWrite=0;memWrite=0;WDRFS=2'bxx;
			if(func3==3'b000)begin//beq
				pcSrc=zeroFlag?1:0;
				aluFunc=1;
			end
			else if(func3==3'b001)begin//bne
				pcSrc=zeroFlag?0:1;
				aluFunc=1;
			end
			else if(func3==3'b100)begin//blt
				pcSrc=ltFlag?1:0;
				aluFunc=4;
			end
			else if(func3==3'b101)begin//bge
				pcSrc=ltFlag?0:1;
				aluFunc=4;
			end
			

		end
		else if(opcode==7'b0110111)begin//u type
			aluSrc=1'bx;immSrc=4;rWrite=1;memWrite=0;WDRFS=3;pcSrc=0;
			aluFunc=0;
		end


	









	end





endmodule
