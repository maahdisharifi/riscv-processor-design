module alu(input [31:0] in1,in2,input [2:0] alufunc,output ltFlag,output reg [31:0] out ,output zeroFlag);
	always @(in1,in2,alufunc)begin
		out=0;

		case(alufunc)
			0:out=in1+in2;//add lw addi
			1:out =in1-in2;//sub
			2:out=in1 & in2; //and
			3:out=in1 | in2;//or
			4: out=($signed(in1) < $signed(in2)) ; //slt;

			5:out=in1 ^ in2;
			6:out= $unsigned(in1) < $unsigned(in2);//sltu
			7:;


		endcase
	end
//bge
assign zeroFlag=(out==0)?1:0;
assign ltFlag =out;
//assign gequalFlag=(in1>=in2)?1:0;
//assign geFlag=out>
//assign signBit=(out[31]);// bge: sign bit==0 pc+=pc+imm
			// blt: sign bit==1 pc+=pc+imm
//assign out= $unsigned(in1) < $unsigned(in2);
endmodule