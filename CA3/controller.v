/*
0:out=in1+in2;//add lw addi
			1:out =in1-in2;//sub
			2:out=in1 & in2; //and
			3:out=in1 | in2;//or
			4: out=(in1<in2)?1:0;  //slt;

			5:out=in1 ^ in2;
			6:out= $unsigned(in1) < $unsigned(in2);//sltu
			7: out=in2;//lui

*/


/*
0:out={{20{instruction[31]}},instruction[31:20]};//i type
			1: out={{12{instruction[31]}},instruction[19:12],instruction[20],instruction[30:21],1'b0};// j type
			2:out={{20{instruction[31]}},instruction[31:20]};// s type
			3: out={{20{instruction[31]}},instruction[31],instruction[7],instruction[30:25],instruction[11:8],1'b0};//b type                       
			4:out={instruction[31:12],12'b0};// u type
*/
module controller(input clk,rst,zeroFlag,ltFlag,input [2:0] func3,input [6:0] opCode,func7,output reg memWrite,adrSrc,irWrite,pcEn,regWrite,
output reg [1:0] aluSrcA,aluSrcB,resSrc,output reg[2:0] aluOp,immSrc);
reg [4:0]ps=0;reg [4:0]ns=0;
	parameter[4:0] IF=0,ID=1,R1=2,R2=3,I1=4,I2=5,LW1=6,LW2=7,LW3=8,JALR1=9, JALR2=10, JALR3=11,SW1=12,
		SW2=13,JAL1=14,JAL2=15,JAL3=16,BS=17,LUI1=18;


	parameter RTYPE= 7'b0110011,
			  ITYPE=7'b0010011,
			  LOADTYPE=7'b0000011,
			  JALR=7'b1100111,
			  STYPE=7'b0100011,
			  JTYPE=7'b1101111,
			  BTYPE=7'b1100011,
			  UTYPE=7'b0110111;
	parameter[2:0] ADD=0,SUB=1,AND=2,OR=3,SCOM=4,XOR=5,UCOM=6,SINPUT=7;

	
	parameter[2:0] IEITYPE=0,IEJTYPE=1,IESTYPE=2,IEBTYPE=3,IEUTYPE=4;
	

	parameter ADDFUNC3=3'b000,
		  ADDFUNC7=7'b0000000,
		  SUBFUNC3=3'b000,
		  SUBFUNC7=7'b0100000,
		  ANDFUNC3=3'b111,
		  ANDFUNC7=7'b0000000,
		  ORFUNC3=3'b110,
		  ORFUNC7=7'b0000000,
		  SLTFUNC3=3'b010,
		  SLTFUNC7=7'b0000000,
		 
		  SLTUFUNC3=3'b011,
		  SLTUFUNC7=7'b0000000,
			ADDIFUNC3=3'b000,
			XORIFUNC3=3'b100,
			ORIFUNC3=3'b110,
			SLTIFUNC3=3'b010,
			SLTIUFUNC3=3'b011,
			/*if(func3==3'b000)begin//beq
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
			end*/
			BEQFUNC3=3'b000,
			BNEFUNC3=3'b001,
			BLTFUNC3=3'b100,
			BGEFUNC3=3'b101;

	always@(posedge clk,posedge rst)begin
		if(rst)
			ps<=0;
		else
			ps<=ns;


	end



	always@(*)begin
		ns=0;
	case(ps)
		IF:ns=ID;
		ID:ns=(opCode== RTYPE)?R1:(opCode== ITYPE)? I1:(opCode==LOADTYPE)?LW1:(opCode==JALR)?JALR1
			:(opCode==STYPE)?SW1:(opCode==JTYPE)?JAL1:(opCode==BTYPE)?BS:(opCode==UTYPE)?LUI1:5'bx;
			
		R1:ns=R2;
		R2:ns=IF;
		I1:ns=I2;
		I2:ns=IF;
		LW1:ns=LW2;
		LW2:ns=LW3;
		LW3:ns=IF;
		JALR1:ns=JALR2;
		JALR2:ns=JALR3;
		JALR3:ns=IF;
		SW1:ns=SW2;
		SW2:ns=IF;
		JAL1:ns=JAL2;
		JAL2:ns=JAL3;
		JAL3:ns=IF;
		BS:ns=IF;
		LUI1:ns=IF;
		/*0:ns=start?1:0;
		1:ns=2;
		2:ns=dvz?0:3;
		3:ns=4;
	//3:begin if(geq==1&&co==0)ns=4; else if(geq==0&&co==0)ns=6 ;else if(co==1)ns=7; end
		4:begin ns=(geq==1&&co==0)?5:(geq==0&&co==0)?9:(co==1)?11:-1; end
		5:ns=6;
		6:ns=7;
		7:ns=8;
		8:ns=ovf?0:4;
		9:ns=10;
		10:ns=ovf?0:4;
		11:ns=0;*/
	
		


	endcase

					end


	always@(*)begin
		{memWrite,adrSrc,irWrite,pcEn,regWrite,aluSrcA,aluSrcB,resSrc,aluOp,immSrc}=0;
	case(ps)
		IF:begin adrSrc=0; irWrite=1;aluSrcA=0;aluSrcB=2;aluOp=ADD;resSrc=2;pcEn=1;end
		ID:begin aluSrcA=1; aluSrcB=1;aluOp=ADD;immSrc=IEBTYPE;                  end
		R1: begin  aluSrcA=2; aluSrcB=0;              
			
				if(func3==ADDFUNC3 && func7==ADDFUNC7) aluOp=ADD;
				else if(func3==SUBFUNC3 && func7==SUBFUNC7) aluOp=SUB;
				else if(func3== ANDFUNC3 && func7==ANDFUNC7) aluOp=AND;
				else if(func3== ORFUNC3 && func7==ORFUNC7) aluOp=OR;
				else if(func3== SLTFUNC3 && func7==SLTFUNC7) aluOp=SCOM;
				else if(func3==SLTUFUNC3 && func7==SLTUFUNC7) aluOp=UCOM;
				
		end
		R2:begin   resSrc=0;regWrite=1;  end
		I1:begin aluSrcA=2;aluSrcB=1;immSrc=IEITYPE;
		
				if(func3==ADDIFUNC3) aluOp=ADD;
				else if(func3==XORIFUNC3) aluOp=XOR;
				else if(func3==ORIFUNC3) aluOp=OR;
				else if(func3== SLTIFUNC3) aluOp=SCOM;
				else if(func3== SLTIUFUNC3) aluOp=UCOM;
				
		
		
		 end
		I2:begin  resSrc=0;regWrite=1; end
		LW1:begin aluSrcA=2;aluSrcB =1;immSrc=IEITYPE;aluOp=ADD; end
		LW2:begin resSrc=0;adrSrc=1;		 end
		LW3:begin  resSrc=1;regWrite=1; end
		JALR1:begin  aluSrcA=2;aluSrcB=1;aluOp=ADD;immSrc=IEITYPE; end
		JALR2:begin pcEn=1;resSrc=0;aluSrcA=1;aluSrcB=2;aluOp=ADD; end
		JALR3:begin resSrc=0; regWrite=1; end
		SW1:begin   aluSrcA=2;aluSrcB=1;immSrc=IESTYPE;aluOp=ADD;           end
		SW2:begin   memWrite=1;resSrc=0;adrSrc=1;    end
		JAL1:begin aluSrcA=1;aluSrcB=2;aluOp=ADD;    end
		JAL2:begin resSrc=0; regWrite=1;aluSrcA=1;aluSrcB=1;immSrc=IEJTYPE;aluOp=ADD; end
		JAL3:begin  resSrc=0;pcEn=1;  end
		BS:begin    resSrc=0;aluSrcA=2;aluSrcB=0;
		          	if(func3==BEQFUNC3)begin  aluOp=SUB;pcEn=(zeroFlag);   end
					else if(func3==BNEFUNC3)begin    aluOp=SUB;pcEn=~zeroFlag;          end
				  	else if(func3==BLTFUNC3)begin  aluOp=SCOM;pcEn=ltFlag;  end
					else if(func3==BGEFUNC3)begin  aluOp=SCOM;pcEn=~ltFlag;  end
				  end
		LUI1:begin immSrc=IEUTYPE; resSrc=3;regWrite=1;  end
	endcase


/*1:begin lda=1;ldb=1;busy=1;cinz=1;end
		2:begin s1m1=0;s0m1=0;s1m2=0;s0m2=0;ldacc=1;ldq=1;busy=1; end
		3:busy=1;
		4:begin       cen=1;  busy=1;                   end
		5:begin   busy=1;   s1m2=0;s0m2=1; ldacc=1;                end
		6:busy=1;
		7:begin busy=1; s1m2=1;s0m2=0;  s1m1=0;s0m1=1; ldacc=1;ldq=1;                     end
		8:busy=1;
		9:begin busy=1; s1m2=1;s0m2=0;  s1m1=1;s0m1=0; ldacc=1;ldq=1;                     end
		10:busy=1;
		11:begin valid=1;busy=1;end*/
	
		end
				






endmodule