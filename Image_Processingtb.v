`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.08.2025 10:34:17
// Design Name: 
// Module Name: Image_Processingtb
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


module Image_Processingtb;
    reg clk;
    reg [7:0] R, G, B;
    reg [7:0] threshold_val;
    wire pixel_out;

    integer i;
    reg [7:0] image_mem [0:(3*64)-1];  // 8x8 image = 64 pixels, each has 3 values

    Image_processing dut(
        .clk(clk), .R(R), .G(G), .B(B),
        .threshold_val(threshold_val),
        .pixel_out(pixel_out)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

initial begin
    threshold_val = 8'd100;
    $readmemh("C:/Users/nagai/OneDrive/Documents/MATLAB/image_data.txt", image_mem);

    $display(" R   G   B   Output");
    for(i=0; i<192; i=i+3) begin
        @(posedge clk);  // Apply on positive edge
        R = image_mem[i];
        G = image_mem[i+1];
        B = image_mem[i+2];
        
        @(posedge clk);  // Wait for processing
        $display("%3d %3d %3d  %b", R, G, B, pixel_out);
    end
    $finish;
end

endmodule


