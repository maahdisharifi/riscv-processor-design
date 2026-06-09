module memoryMux(input [31:0] in1,in2,input addrSrc,output [31:0] out);

assign out=	(addrSrc==0)? in1:(addrSrc==1)?in2:31'bx;








endmodule
