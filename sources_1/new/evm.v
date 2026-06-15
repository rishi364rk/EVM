`timescale 1ns / 1ps
module voting_machine(
 input clk,reset,mode,
 input button1,button2,button3,button4,
 output [7:0] leds
 );
 
 wire valid_vote_1,valid_vote_2,valid_vote_3,valid_vote_4;
 wire [7:0] can1_vote_total,can2_vote_total,can3_vote_total,can4_vote_total;
 wire anyvalidvote;
 
 assign anyvalidvote = valid_vote_1 | valid_vote_2 | valid_vote_3 | valid_vote_4;
 
 buttoncontrol b1(.clk(clk),.reset(reset),.button(button1),.valid_vote(valid_vote_1));
 buttoncontrol b2(.clk(clk),.reset(reset),.button(button2),.valid_vote(valid_vote_2));
 buttoncontrol b3(.clk(clk),.reset(reset),.button(button3),.valid_vote(valid_vote_3));
 buttoncontrol b4(.clk(clk),.reset(reset),.button(button4),.valid_vote(valid_vote_4));
 
 votelogger vl(.clk(clk),.reset(reset),.mode(mode),
 .can1_vote_valid(valid_vote_1),.can2_vote_valid(valid_vote_2),.can3_vote_valid(valid_vote_3),.can4_vote_valid(valid_vote_4),
 .can1_vote_total(can1_vote_total),.can2_vote_total(can2_vote_total),.can3_vote_total(can3_vote_total),.can4_vote_total(can4_vote_total));
 
 
 modecontrol mc(.clk(clk),.reset(reset),.mode(mode),
 .valid_vote_casted(anyvalidvote),
 .can1_vote_total(can1_vote_total),.can2_vote_total(can2_vote_total),.can3_vote_total(can3_vote_total),.can4_vote_total(can4_vote_total),
 .can1_result_pressed(valid_vote_1),.can2_result_pressed(valid_vote_2),.can3_result_pressed(valid_vote_3),.can4_result_pressed(valid_vote_4),
 .leds(leds));
 
 endmodule
 
 
        
                

