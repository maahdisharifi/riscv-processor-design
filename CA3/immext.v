module immExt(input[2:0]  immSrc,input [31:0] instruction  ,output reg [31:0] out);
	always@(immSrc,instruction)begin
		out=0;
		case(immSrc)

			0:out={{20{instruction[31]}},instruction[31:20]};//i type
			1: out={{12{instruction[31]}},instruction[19:12],instruction[20],instruction[30:21],1'b0};// j type
			2:out={{20{instruction[31]}},instruction[31:20]};// s type
			3: out={{20{instruction[31]}},instruction[31],instruction[7],instruction[30:25],instruction[11:8],1'b0};//b type                                // btype
			4:out={instruction[31:12],12'b0};// u type
		endcase
	end
///instruction[31:12]
		


endmodule
