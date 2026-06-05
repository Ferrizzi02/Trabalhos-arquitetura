module pisca_led #(
    parameter CLK_FREQ_HZ = 50000000
)(
    input clk,
    input reset,   // 1 = LED apagado, 0 = pisca
    output reg led
);

    reg [25:0] cnt;
    always @(posedge clk) begin
        if (reset) begin
            cnt <= 0;
            led <= 0;
        end else begin
            if (cnt >= CLK_FREQ_HZ - 1) begin
                cnt <= 0;
                led <= ~led;
            end else begin
                cnt <= cnt + 1;
            end
        end
    end

endmodule