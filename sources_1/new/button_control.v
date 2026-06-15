module buttoncontrol(
input button,
input clk,
input reset,
output reg valid_vote
);
reg [30:0] timecount;

always@(posedge clk)
    begin
        if(reset)
            timecount<=0;
        else 
            begin
                if(button & (timecount < 11))
                    timecount<=timecount+1;
                else if(!button)
                    timecount<=0;
            end
     end       
        
always@(posedge clk)
    begin
        if(reset)
            valid_vote=1'b0;
        else
            begin
                if(timecount==10)
                    valid_vote=1'b1;
                else
                    valid_vote=1'b0;
            end
    end
    
endmodule   
