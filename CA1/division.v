module dp(input [9:0]ain,bin,input s1m2,s0m2, ldacc, ldc,cen, s1m1,s0m1, ldq, ldB,srst,clk,ldA,output cout,goreq,output[9:0] q,output dvz,ovfres,busy,valid);
//Areg(input clk,ldA,srst,input [9:0] ain,output reg [9:0] aout)
wire[9:0] aout,bout,qin;
//wire cout;
wire [3:0]counterOut;
wire [10:0]accin,accout,subres;
wire eqcmpres,qfn;
 Areg c1( clk,ldA,srst, ain, aout);
 Breg c2( clk,ldB,srst, bin, bout);
 //Qreg c3( clk,ldq,srst,inq,qout);
Qreg c3( clk,ldq,srst,qin,q);
 mux1 c4( s1m1,s0m1,{aout[8:0],1'b0},{q[8:0],1'b1},{q[8:0],1'b0},qin);
counter c5( clk,srst,ldc,cen, cout,counterOut);
 dvz c6( bout,dvz);
 accreg c7( clk,ldacc,srst,accin,accout);
goreqComp c8(accout,{1'b0,bout},goreq);
sub c9(accout,{1'b0,bout},subres);
 mux2 c10( s1m2,s0m2,{10'b0,aout[9]},subres,{accout[9:0],q[9]},accin);
eqcomp c11(counterOut,eqcompres);
qftn c12(q[9:4],qfn);
ovf c13(eqcompres,qfn, ovfres);

endmodule
