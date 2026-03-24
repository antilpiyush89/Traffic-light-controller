`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.03.2026 13:44:45
// Design Name: 
// Module Name: traffic_tb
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


module traffic_tb;

        // Inputs (regs)
        reg clk,clear, X;
        // Outputs (wire)
        wire [1:0] hwy,cntry;
        
        // Instantiating unit under test (uut)
        
        traffic uut(.clk(clk), .clear(clear), .X(X), .hwy(hwy), .cntry(cntry));
        
        // Clock generation 10ns (100MHz)
        always #5 clk =~clk;
        
        // Initialize
        initial begin
        clk = 0;
        clear = 1;
        X=0;
        
        #20 clear = 0;
        
        #50 X = 0;
        #40 X = 1;
        #100 X = 0;
        
        #100 $finish;
        end
        
        initial begin
         $monitor("Time = %t | CLEAR = %b | SENSOR = %b | HWY = %b | CNTRY = %b", $time, clear,X, hwy, cntry);
        end
        
        
        
        
endmodule
