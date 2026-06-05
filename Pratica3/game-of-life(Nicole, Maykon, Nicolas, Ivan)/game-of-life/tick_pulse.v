module game_tick_generator #(
    parameter CLK_FREQ = 10_000_000,      // 25 MHz
    parameter TICK_INTERVAL_SECONDS = 1   // 2 segundos entre ticks
)(
    input clk,
    input reset,          // ativo alto: 1 = reset, 0 = rodando
    output reg tick,      // pulso de 1 ciclo de clock
    output reg tick_led   // pisca na frequência do tick (para debug)
);

    localparam MAX_COUNT = (CLK_FREQ * TICK_INTERVAL_SECONDS); // 50.000.000
    reg [31:0] counter;

    always @(posedge clk) begin
        if (reset) begin
            counter <= 0;
            tick <= 0;
            tick_led <= 0;
        end else begin
            if (counter == MAX_COUNT - 1) begin
                counter <= 0;
                tick <= 1;           // pulso de 1 ciclo
                tick_led <= ~tick_led;  // alterna a cada tick (útil para LED)
            end else begin
                counter <= counter + 1;
                tick <= 0;           // desliga o pulso após 1 ciclo
            end
        end
    end

endmodule