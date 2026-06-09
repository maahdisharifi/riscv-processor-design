module cu(input clk,srst,ovf,dvz, start,geq,co,output reg ldacc,ldq, lda,ldb,busy,cinz,s1m1,s0m1,s1m2,s0m2,cen,valid);
reg [3:0]ps,ns;
always@(posedge clk)begin
	if(srst)
		ps<=0;
	else
		ps<=ns;


end
always@(start,geq,co,ps,dvz,ovf)begin
ns=0;
case(ps)
	0:ns=start?1:0;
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
	11:ns=0;
	



endcase

end
always@(ps)begin
{lda,ldb,busy,cinz,s1m1,s0m1,s1m2,s0m2,cen,valid,ldacc,ldq}=12'b0;
case(ps)
	0:;
	1:begin lda=1;ldb=1;busy=1;cinz=1;end
	2:begin s1m1=0;s0m1=0;s1m2=0;s0m2=0;ldacc=1;ldq=1;busy=1; end
	3:busy=1;
	4:begin       cen=1;  busy=1;                   end
	5:begin   busy=1;   s1m2=0;s0m2=1; ldacc=1;                end
	6:busy=1;
	7:begin busy=1; s1m2=1;s0m2=0;  s1m1=0;s0m1=1; ldacc=1;ldq=1;                     end
	8:busy=1;
	9:begin busy=1; s1m2=1;s0m2=0;  s1m1=1;s0m1=0; ldacc=1;ldq=1;                     end
	10:busy=1;
	11:begin valid=1;busy=1;end
endcase



 

end

















endmodule
