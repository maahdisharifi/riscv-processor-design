module register_file(input clk,rst,input [4:0] read_addr1, read_addr2,
 write_addr,input[31:0] write_data,input write_enable,output reg [31:0] read_data1, read_data2);

// Declare the register array
reg [31:0] registers [0:31];
integer i;
always @(posedge rst)begin
	if(rst) registers[0]=0;
		

end
	
	
// Write operation (synchronous with clock)
always @(negedge clk) begin
	//registers[0]=0;
   //if(rst)begin
	//for(i=0;i<32;i=i+1)
		//registers[i]=0;
	//	registers[0]=0;
	//end
     if (write_enable) begin
        registers[write_addr] <= write_data;
    end
end

// Read operation (asynchronous)
always @(*) begin
    read_data1 = registers[read_addr1];
    read_data2 = registers[read_addr2];
end

endmodule

