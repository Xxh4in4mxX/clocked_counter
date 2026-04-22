`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/06/2026 09:09:19 PM
// Design Name: 
// Module Name: one_hertz_counter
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


module one_hertz_counter(
    input clk,
    output one_hertz
    );
    reg [26:0] one_hertz_count = 27'b0;
    reg        oh = 1'b0;
    always @(posedge clk) begin
        // 100 MHz = 100 000 000 Hz
        if (one_hertz_count == 27'd49999999)
        begin
            oh <= ~oh;
            one_hertz_count <= 27'd0;
        end
        else
        begin
            one_hertz_count <= one_hertz_count + 1;
        end
    end
    assign one_hertz = oh;
endmodule
