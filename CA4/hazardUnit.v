/*module hazardUnit ( RegWriteM, RegWriteW , RDM , RDW , Rs1E , Rs2E , ForwardAE , ForwardBE , StallF ,
	 StallD , FlushD , FlushE , Rs1E0 , Rs1D , Rs2D , RDE ,PCSrcE );
	input RegWriteM , RegWriteW , Rs1E0 ;
	input [1:0]PCSrcE;
	input [4:0] RDM , RDW , Rs1E , Rs2E , RDE , Rs1D , Rs2D ;
	output reg FlushE , FlushD , StallD , StallF ;
	output reg [1:0] ForwardAE , ForwardBE ;
	reg lwStall ;
	always @ ( RegWriteM , RegWriteW , RDM , RDW , Rs1E , Rs2E , Rs1E0 , Rs2D ) begin
		lwStall = (((Rs1D == RDE) || (Rs2D == RDE)) && Rs1E0 ) ;
		StallD = lwStall;
		StallF = lwStall ;
		
arman		FlushD = PCSrcE ;
		FlushE = lwStall || PCSrcE ;

		if ((RegWriteM && ( RDM == Rs1E )) && ( Rs1E != 0 )) ForwardAE = 2'b10 ;
		else if (( RegWriteW && (Rs1E==RDW)) && ( Rs1E != 0 )) ForwardAE = 2'b01 ;
		else ForwardAE = 2'b0 ;

		if  ((RegWriteM && ( RDM == Rs2E )) && ( Rs2E != 0 )) ForwardBE = 2'b10 ;
		else if (( RegWriteW && (Rs2E==RDW)) && ( Rs2E != 0 )) ForwardBE = 2'b01 ;
		else ForwardBE = 2'b0 ;
	 end
endmodule*/

module HazardUnit(
    input [4:0] Rs1D, Rs2D, RdE, RdM, RdW, Rs1E, Rs2E,
    input [1:0] PCSrcE,
    input reg regWriteM, regWriteW, resultSrc0,
    output reg [1:0] forwardAE, forwardBE,
    output reg stallF, stallD, flushD, flushE
);

    // Check if Rs1E and Rs2E are not zero
    reg rs1EIsNotZero, rs2EIsNotZero;
    always @* begin
        rs1EIsNotZero = (Rs1E != 5'b0);
        rs2EIsNotZero = (Rs2E != 5'b0);
    end

    // Forwarding logic
    always @* begin
        forwardAE = rs1EIsNotZero ? 2'b00 :
                    (Rs1E == RdM && regWriteM) ? 2'b10 :
                    (Rs1E == RdW && regWriteW) ? 2'b01 : 2'b00;
        forwardBE = rs2EIsNotZero ? 2'b00 :
                    (Rs2E == RdM && regWriteM) ? 2'b10 :
                    (Rs2E == RdW && regWriteW) ? 2'b01 : 2'b00;
    end

    // Load-use stall control
    reg lwStall;
    always @* begin
        lwStall = (((Rs1D == RdE) || (Rs2D == RdE)) && resultSrc0);
    end

    // Stall control
    assign {stallF, stallD} = lwStall ? 2'b11 : 2'b00;

    // Flush control
    assign flushD = (PCSrcE != 2'b00);
    assign flushE = lwStall || (PCSrcE != 2'b00);

endmodule





/*module HazardUnit(Rs1D, Rs2D, RdE, RdM, RdW, Rs2E, Rs1E,
                 PCSrcE, resultSrc0, regWriteW,
                 regWriteM, stallF, stallD, flushD,
                 flushE, forwardAE, forwardBE);

    input [4:0] Rs1D, Rs2D, RdE, RdM, RdW, Rs1E, Rs2E;
    input [1:0] PCSrcE;
    input regWriteM, regWriteW, resultSrc0;
    output reg [1:0] forwardAE, forwardBE;
    output reg stallF, stallD, flushD, flushE;

ca
    always @(Rs1E or RdM or RdW or regWriteM or regWriteW) begin
        if(Rs1E == 5'b0)
            forwardAE <= 2'b00;
        else if((Rs1E == RdM) && regWriteM)
            forwardAE <= 2'b10;
        else if((Rs1E == RdW) && regWriteW)
            forwardAE <= 2'b01;
        else 
            forwardAE <= 2'b00;
    end    
    always @(Rs2E or RdM or RdW or regWriteM or regWriteW) begin
        if(Rs2E == 5'b0)
            forwardBE <= 2'b00;
        else if((Rs2E == RdM) && regWriteM)
            forwardBE <= 2'b10;
        else if((Rs2E == RdW) && regWriteW)
            forwardBE <= 2'b01;
        else 
            forwardBE <= 2'b00;
    end 
                                
    reg lwStall;
    assign lwStall = ((((Rs1D == RdE) || (Rs2D == RdE)) && resultSrc0)) ? 1'b1 : 1'b0;

    assign stallF = lwStall;
    assign stallD = lwStall;

    assign flushD = (PCSrcE != 2'b00) ? 1'b1 : 1'b0 ;
    assign flushE = lwStall || (PCSrcE != 2'b00);

endmodule*/
