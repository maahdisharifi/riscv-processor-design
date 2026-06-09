module data_memory(input clk,rst,input [31:0] address, input [31:0] write_data, input write_enable, output reg [31:0] read_data );

    // Declare memory array with 32-bit width and lets say 256(2^8) depht
    reg [31:0] memory_array [0:255];
	integer i;
    initial begin
        $readmemb("data.txt", memory_array);
    end
    always @(address or write_data or write_enable) begin
        
        // Read operation
        read_data <= memory_array[address[7:2]];
    end
    always @(posedge clk,posedge rst) begin
	//if(rst)begin
	//for(i=0;i<256;i=i+1)
		//memory_array[i] <= 0;
	//end
    	if (write_enable) begin
        	memory_array[address[7:0]] <= write_data;
    	end
    end


endmodule



