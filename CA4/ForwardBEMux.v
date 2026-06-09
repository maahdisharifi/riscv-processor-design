module ForwardBEMux(input[31:0] in1,in2,in3,input[1:0]ForwardBE,output reg[31:0] out);
    always@(*)begin
        out=0;
        if(ForwardBE==0)
            out=in1;
        else if(ForwardBE==1)
            out=in2;
        else if(ForwardBE==2)
            out=in3;

    end





endmodule
