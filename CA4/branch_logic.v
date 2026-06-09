
// 0 >pc 1>jupm 2 >jupmr 3> beq 4> bne 5 >bge 6>blt

module branch_logic(input[2:0]pcCondition,input zeroFlag,ltFlag,output reg[1:0] pcSrc);
    
    always@(*)begin
        pcSrc=0;
        if(pcCondition==0)// No jump No branch
            pcSrc=0;

        else if(pcCondition==1) //jump
            pcSrc=1;
        else if(pcCondition==2)//jalr
            pcSrc=2;

        else if(pcCondition==3)//beq
            pcSrc=zeroFlag?1:0;
        else if(pcCondition==4)//bne
            pcSrc=zeroFlag?0:1;
        else if(pcCondition==5)//bge
            pcSrc=ltFlag?0:1;

        else if(pcCondition==6)//blt
            pcSrc=ltFlag?1:0;

        


       




    end







endmodule
