module mux2(input s1,s0,input[10:0]in1,in2,in3,output reg [10:0]out);
always@(s1,s0,in1,in2,in3)begin
out=0;
if(s1==0&&s0==0)
out=in1;
else if(s1==0&&s0==1)
out=in2;
else if(s1==1&&s0==0)
out=in3;




end



endmodule
