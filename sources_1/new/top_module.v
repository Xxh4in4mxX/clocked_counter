module top_module(
    input clk,
    input [7:0] sw,
    input btnC,
    output [9:0] led,
    output [6:0] seg,
    output [3:0] an,
    output RsRx
    );
    // bus for selected_data in the digit_selector module
    wire clk_60Hz;
    wire [3:0] selected_data;
    
    clk_60Hz my_60Hz_clk(
        .clk(clk),
        .clk60(clk_60Hz)
    );
    digit_selector my_digit_selector(
        .clk60(clk_60Hz),
        .sw(sw),
        .an(an),
        .data(selected_data)
    );
    assign led[7:0] = sw;
    // replace with display controller
    bcd_counter lower_counter(
        .sw(selected_data),
        .seg(seg)
    );
    uart_tx my_uart_tx(
        .clk(clk),
        .data(sw),
        .tx_start(btnC), // trigger signal from the last switch
        .tx_out(RsRx),  // output to the LED9 for testing
        .tx_done(led[8])  // indicate transmission is done on the LED8 for testing
    );
endmodule

module uart_tx(
    input clk,        // 100Hz
    input [7:0] data, // assigned from switch
    input tx_start,   // set to the middle button in FPGA (BTNC) -> trigger signal
    output reg tx_out,  // serial output
    output tx_done      // complete transmission
);
    parameter CLK_FREQ = 100_000_000;
    parameter BAUD_RATE = 115_200;
    localparam BIT_TIME = CLK_FREQ / BAUD_RATE; // BIT_TIME = 868 clock is spend on 1 bit

    reg [3:0]  state = 4'b0;
    reg [15:0] counter = 0;
    reg [7:0]  shift_reg = 0;

    always @(posedge clk) begin
        case (state)
            0: begin    // IDLE
                tx_out <= 1;
                if (tx_start) begin
                    shift_reg <= data;
                    state <= 1;
                    counter <= 0;
                end
            end
            1: begin    // START BIT
                tx_out <= 0;
                if (counter == BIT_TIME - 1) begin
                    counter <= 0;
                    state   <= 2;
                end else counter <= counter + 1;
            end
            10: begin   // STOP BIT
                tx_out <= 1;
                if (counter == BIT_TIME - 1) begin
                    counter <= 0;
                    state   <= 0;
                end else counter <= counter + 1;
            end
            default: begin   // DATA BIT
                tx_out <= shift_reg[state - 2];
                if (counter == BIT_TIME - 1) begin
                    counter <= 0;
                    state   <= state + 1;
                end else counter <= counter + 1;
            end
        endcase
    end
    assign tx_done = (state == 0);
endmodule