`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/23/2026 09:20:50 PM
// Design Name: 
// Module Name: top_module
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




module bcd_counter(
    input [3:0] sw,
    output [6:0] seg
);
    reg [6:0] seg_temp;
    assign seg = seg_temp;
    always @(*) begin
        case (sw)
            4'h0: seg_temp = 7'b100_0000;
            4'h1: seg_temp = 7'b111_1001;
            4'h2: seg_temp = 7'b010_0100;
            4'h3: seg_temp = 7'b011_0000;
            4'h4: seg_temp = 7'b001_1001;
            4'h5: seg_temp = 7'b001_0010;
            4'h6: seg_temp = 7'b000_0010;
            4'h7: seg_temp = 7'b111_1000;
            4'h8: seg_temp = 7'b000_0000;
            4'h9: seg_temp = 7'b001_0000;
            4'ha: seg_temp = 7'b000_1000;
            4'hb: seg_temp = 7'b000_0011;
            4'hc: seg_temp = 7'b100_0110;
            4'hd: seg_temp = 7'b010_0001;
            4'he: seg_temp = 7'b000_0110;
            4'hf: seg_temp = 7'b000_1110;
            default:  seg_temp = 7'b111_1111;
        endcase
    end
endmodule

// module digit_selector(
//     input clk60,
//     input [7:0] sw,
//     // select the anode to light up
//     output [3:0] an
// );
//     reg [1:0] counter_to_three = 2'd0;
//     reg [3:0] temp_an;
//     always @(posedge clk60) begin
//         temp_an <= 4'b1111 & ~(1 << counter_to_three);
//         if (counter_to_three == 2'd1)
//             counter_to_three <= 2'd0;
//         else begin
//             counter_to_three <= counter_to_three + 2'd1;
//         end        
//     end
//     assign an = temp_an;
// endmodule



