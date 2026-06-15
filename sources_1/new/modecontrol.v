`timescale 1ns / 1ps
module modecontrol(
input clk,reset,mode,
input valid_vote_casted,
input [7:0] can1_vote_total,can2_vote_total,can3_vote_total,can4_vote_total,
input can1_result_pressed,can2_result_pressed,can3_result_pressed,can4_result_pressed,
output reg [7:0] leds
);

reg [30:0] counter;

always@(posedge clk)
    begin
        if(reset)  //on reset the counter resets to 0
            counter<=0;
        else if(valid_vote_casted)  //to make the counter proceed by 1 
            counter<=counter+1;
        else if(counter!=0 & counter<10) //after counter reaches one we want to make leds glow till 10 clk cycles
            counter<=counter+1;
        else //after that make the counter=0 so that the leds will turn off
            counter<=0;
     end
     
always@(posedge clk)
    begin
        if(reset)
            leds<=0;
        else
            begin
                if((mode==0) & (counter>0)) //here we make leds glow 
                    leds<=8'hff;
                else if(mode==0)  //counter==0 so no leds must glow
                    leds<=8'h00;
                else if(mode==1) //here result is displayed on leds
                    begin
                        if(can1_result_pressed)
                            leds<=can1_vote_total;
                        else if(can2_result_pressed)
                            leds<=can2_vote_total;
                        else if(can3_result_pressed)
                            leds<=can3_vote_total;
                        else if(can4_result_pressed)
                            leds<=can4_vote_total;
                    end
            end
    end
    
 endmodule
 
