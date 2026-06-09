module all(input clk,srst, start,input [9:0]ain,bin,output ovf,busy,dvz,valid,output [9:0] out);

wire geq,co,lda,ldb,cinz,s1m1,s0m1,s1m2,s0m2,cen,ldacc,ldq;


cu x( clk,srst,ovf,dvz, start,geq,co,ldacc,ldq,lda,ldb,busy,cinz,s1m1,s0m1,s1m2,s0m2,cen,valid);
dp y(ain,bin, s1m2,s0m2, ldacc, cinz,cen, s1m1,s0m1, ldq, ldb,srst,clk,lda, co,geq,out,dvz,ovf,busy,valid);






endmodule
