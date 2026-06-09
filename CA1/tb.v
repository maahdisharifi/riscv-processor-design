`timescale 1ns/1ns


module tb();
wire ovf,busy, dvz,valid;
wire [9:0]out;
reg clk=0;
reg srst ,start;
reg [9:0]ain,bin;
always #37 clk=~clk;


all x( clk,srst, start,ain,bin,ovf,busy,dvz,valid,out);
initial begin
ain =10'b001010_0000;
bin= 10'b000010_0000;
srst=0;
#40
start=1;
#200 start=0;
#4000
ain =10'b001010_0000;
bin= 10'b0;
#20 start=1;
#150 start=0;
#300
ain =10'b011110_0000;//30
bin= 10'b001111_0000;//15
#20 start=1;
#150 start=0;
#4000
ain =10'b111111_0000;
bin= 10'b000000_1000;
#20 start=1;
#150 start=0;
#2800
$stop;


end










endmodule
