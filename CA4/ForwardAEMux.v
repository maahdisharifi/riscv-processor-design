module ForwardAEMux(input[31:0] in1,in2,in3,input[1:0]ForwardAE,output reg[31:0] out);
    always@(*)begin
        out=0;
        if(ForwardAE==0)
            out=in1;
        else if(ForwardAE==1)
            out=in2;
        else if(ForwardAE==2)
            out=in3;

    end





endmodule
