`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.08.2025 10:30:41
// Design Name: 
// Module Name: Image_processing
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


//=============================================================
// Image Processing Unit (Grayscale + Threshold) - DUT
// Module Name: Image_processing
//=============================================================

module Image_processing(
    input clk,
    input [7:0] R, G, B,
    input [7:0] threshold_val,
    output pixel_out
);
    wire [7:0] gray_pixel;

    // Optimized grayscale calculation: (R+G+B)/3
    assign gray_pixel = (R + G + B) / 3;

    // Threshold operation
    reg pixel_out_reg;
    always @(*) begin
        if(gray_pixel > threshold_val)
            pixel_out_reg = 1'b1;
        else
            pixel_out_reg = 1'b0;
    end

    assign pixel_out = pixel_out_reg;
endmodule

