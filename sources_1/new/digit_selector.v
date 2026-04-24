module digit_selector(
    input clk60,
    input [7:0] sw,
    output [3:0] an,
    output [3:0] data
);
    parameter ONES = 1'b0, TENS = 1'b1;
    reg state=ONES, next;
    reg [3:0] data_reg;
    reg [3:0] an_reg;
    always @(*) begin
        case (state)
            ONES: begin
                next = TENS;
                data_reg = sw[3:0];
                an_reg   = 4'b1110;
            end
            TENS: begin
                next = ONES;
                data_reg = sw[7:4];
                an_reg = 4'b1101;
            end
        endcase
    end
    always @(posedge clk60) begin
        state <= next;
    end
    assign data = data_reg;
    assign an   = an_reg;
endmodule