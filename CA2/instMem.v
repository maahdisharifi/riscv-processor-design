module instructionMem(input [31:0] address, output reg [31:0] data);

    // Define the memory size, here it's set to 256 locations (32-bit each)
    reg [31:0] memory_array[16:0];

    initial begin
        // Initialize memory with some instructions (in hex for simplicity)


	memory_array[0] = 32'b00000000000000000000010010010011; // NOP
        memory_array[1] = 32'b00000000000000000000100100010011; // Example instruction
        memory_array[2] = 32'b00000000000000000000001010010011;
	memory_array[3]= 32'b00000000100100000000001100010011;
	memory_array[4]= 32'b00000000000000101000001110010011;
 	memory_array[5]=32'b00000010011000101101000001100011;
	memory_array[6]=32'b00000000000000111101111000000011;
	memory_array[7]=32'b00000001110010010011111010110011;
	memory_array[8]=32'b00000000000011101000010001100011;
	memory_array[9]=32'b00000000000011100000100100110011;
	memory_array[10]=32'b00000000010000111000001110010011;
	memory_array[11]=32'b00000000000100101000001010010011;
	memory_array[12]=32'b11111110010111111111000011101111;
	memory_array[13]=32'b0;
	memory_array[14]=32'b0;
	memory_array[15]=32'b0;








    end

    always @(address) begin
        // Read the instruction from memory at the given address
        data = memory_array[address[31:2]]; // Assuming word-aligned addresses
    end

endmodule

