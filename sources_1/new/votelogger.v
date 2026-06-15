`timescale 1ns / 1ps
module votelogger(
input clk,reset,mode,
input can1_vote_valid,can2_vote_valid,can3_vote_valid,can4_vote_valid,
output reg [7:0] can1_vote_total,can2_vote_total,can3_vote_total,can4_vote_total);

always@(posedge clk)
    begin
        if(reset)
            begin
                can1_vote_total<=0;
                can2_vote_total<=0;
                can3_vote_total<=0;
                can4_vote_total<=0;
            end
        else
            begin
                if(can1_vote_valid & (mode==0)) //mode 0 is voting mode
                    can1_vote_total<=can1_vote_total+1;
                else if(can2_vote_valid & (mode==0)) 
                    can2_vote_total<=can2_vote_total+1;
                else if(can3_vote_valid & (mode==0)) 
                    can3_vote_total<=can3_vote_total+1;
                else if(can4_vote_valid & (mode==0)) 
                    can4_vote_total<=can4_vote_total+1;
            end
     end
 endmodule
