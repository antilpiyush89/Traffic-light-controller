`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.03.2026 19:40:14
// Design Name: 
// Module Name: traffic
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

// Traffic light controller module
// Highway signal (hwy) and country road signal (cntry)
module traffic(clk, clear,X, hwy, cntry);
       input clk, clear;  // Timing and clear signals
       input X;           // input sensor on country road 
       output reg [1:0] hwy,cntry; // highway and country road signal
       reg [1:0] state,next_state; // state transition variables
       
       // Color encoded parameters
       parameter green = 2'b00, yellow = 2'b01, red = 2'b10;
       
       // State encoded parameters
       // S0 - highway = green, cntry = red
       // S1 - highway = yellow, cntry = red
       // S2 - highway = red, cntry = green
       // S3 - highway = red, cntry = yellow
       
       parameter S0 = 2'b00, S1 = 2'b01, S2 = 2'b10, S3 = 2'b11;
       
       // State update logic (Sequential)
       always @( posedge clk or posedge clear) begin
              if(clear) state <= S0; 
              else state <= next_state; 
       end
       
       //Next state decision logic(combinational)
       always @(state or X) begin
              case(state)
              S0: if(X)next_state = S1; // car on cntry road sensed then move to S1
                  else next_state = S0; // if no car on cntry road then remain on S0
              S1: next_state = S2;
              S2: if(!X) next_state = S3; //if no car on cntry road after cntry road 
              // signal has changed to green signal then switch to state s3, where cntry road signal becomes yellow
                  else next_state = S2;
              S3: next_state = S0;
              default next_state = S0; // Incase of error the default next state remains S0, prevent latch formation
              endcase
       end
       
       //Output logic (combinational), the actual led's at the traffic intersection
       
       always @(state) begin
              case(state)
              S0: begin hwy = green; cntry = red; end
              S1: begin hwy = yellow; cntry = red; end
              S2: begin hwy = red; cntry = green; end
              S3: begin hwy = red; cntry = yellow; end
              default: begin hwy = red; cntry = red; end // if error occurs then default to this condition, prevent latch formation
              endcase
              
       end
endmodule
