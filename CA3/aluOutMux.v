module aluOutMux(input[31:0] in1,in2,in3 ,in4,input[1:0] resSrc,output reg[31:0] out);
	always@(*)begin
		out =0;
		if(resSrc==0) out=in1;
		else if(resSrc==1) out=in2;
		else if(resSrc==2) out=in3;
		else if(resSrc==3)out=in4;



	end







endmodule
