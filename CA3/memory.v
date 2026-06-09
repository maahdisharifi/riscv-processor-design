module memory(input clk,rst,writeEn,input [31:0] writeData,addr,output reg [31:0]readData);

	reg [31:0] memory_array [0:255];
	
	always @(addr or writeData or writeEn) begin
        
        // Read operation
        	readData <= memory_array[addr[31:2]];
    	end


	
        // Initialize memory with some instructions (in hex for simplicity)
		initial begin
        		$readmemb("m.txt", memory_array);
    		end


   

	integer i;
	always @(posedge clk,posedge rst) begin
		//if(rst)begin
		//for(i=0;i<256;i=i+1)
			//memory_array[i] <= 0;
			//end
    		if (writeEn) begin
        		memory_array[addr[7:0]] <= writeData;
    		end




	end







endmodule
