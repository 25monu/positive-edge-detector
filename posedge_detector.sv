`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.12.2026 16:40:54
// Design Name: 
// Module Name: posedge_detector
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


module posedge_detector(
input logic clk,
input logic rstn,
input logic in,
output logic posedge_out

    );
    
logic posedge_detector_q;

always_ff @(posedge clk or negedge rstn)begin
       if(!rstn)begin
         posedge_detector_q <= 1'b0;
       end
       else begin
         posedge_detector_q <= in;
       end
end

assign posedge_out = (~ posedge_detector_q) & in ;
endmodule
