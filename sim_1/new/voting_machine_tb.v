`timescale 1ns / 1ps

module voting_machine_tb;
    reg clk,reset,mode;
    reg button1,button2,button3,button4;
    wire [7:0] leds;
    
    voting_machine v1(clk,reset,mode,button1,button2,button3,button4,leds);
    
    initial 
        begin
        clk=0;
        end
    always #5 clk=~clk;
    
    initial
        begin
            reset=1; mode=0; button1=0; button2=0; button3=0; button4=0;
            #100;   //global reset
       
            #100 reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            #5 reset=0; mode=0; button1=1; button2=0; button3=0; button4=0;
            #10 reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            #5 reset=0; mode=0; button1=1; button2=0; button3=0; button4=0;
            #200 reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            #5  reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            #10 reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            #5  reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            
            
            #5 reset=0; mode=0; button1=0; button2=1; button3=0; button4=0;
            #200 reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            #5  reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            #10 reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            #5  reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            
            
            #5 reset=0; mode=0; button1=0; button2=1; button3=1; button4=0;
            #200 reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            #5  reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            #10 reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            #5  reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            
            
            
            #5 reset=0; mode=1; button1=0; button2=1; button3=0; button4=0;
            #200 reset=0; mode=1; button1=0; button2=0; button3=1; button4=0;
            #5  reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            #10 reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            #5  reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            
            
            
            #5 reset=0; mode=0; button1=0; button2=0; button3=1; button4=0;
            #200 reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            #5  reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            #10 reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            #5  reset=0; mode=0; button1=0; button2=0; button3=0; button4=0;
            
            $finish;
            
        end
           
initial 
    begin
        $monitor($time,"mode = %b, button1=%b, button2=%b, button3=%b, button4=%b, leds=%d ,can1=%d, can2=%d, cand3=%d",mode,button1,button2,button3,button4,leds,v1.can1_vote_total,v1.can2_vote_total,v1.can3_vote_total);
     end
endmodule
