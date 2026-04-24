`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/24/2026 09:38:13 AM
// Design Name: 
// Module Name: clock_divider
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


module clk_60Hz(
    input clk,
    output clk60
);
    reg [17:0] counter = 18'h0;
    reg controller = 1'b0;
    assign clk60 = controller;
    always @(posedge clk) begin
        if (counter == 18'd208_333) begin
            counter <= 18'h0;
            controller <= ~controller;
        end else begin
            counter <= counter + 1'h1;
        end
    end
endmodule
