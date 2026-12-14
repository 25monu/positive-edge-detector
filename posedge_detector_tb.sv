`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.12.2026 16:47:45
// Design Name: 
// Module Name: posedge_detector_tb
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


module posedge_detector_tb;

    logic clk;
    logic rstn;
    logic in;
    logic posedge_out;

    posedge_detector dut (
        .clk(clk),
        .rstn(rstn),
        .in(in),
        .posedge_out(posedge_out)
    );

    // Clock generation
    initial clk = 0;
    always #5 clk = ~clk;

    // Stimulus
    initial begin
        rstn = 0;
        in   = 0;
        #20;

        rstn = 1;
        #10;

        // Rising edge
        in = 1;
        #20;

        // Stay high
        #20;

        // Falling edge
        in = 0;
        #20;

        // Another rising edge
        in = 1;
        #20;

        // Multiple edges
        in = 0;
        #10;
        in = 1;
        #10;
        in = 0;
        #10;
        in = 1;
        #30;

        $finish;
    end

endmodule
