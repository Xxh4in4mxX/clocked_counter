`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/07/2026 10:45:27 AM
// Design Name: 
// Module Name: decimal_counter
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


module decimal_counter(
    input   clk_1Hz,
    input   ena,
    output  [3:0] number 
    );
    always @(posedge clk_1Hz) begin
        if (ena) begin
            if (number == 4'd9) begin
                number <= 4'd0;
            end else begin
                number <= number + 4'd1;
            end
        end else begin
            number <= number;
        end
    end
endmodule
