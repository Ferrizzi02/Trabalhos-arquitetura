module divisor_clock (
    input clk_50mhz,
    output reg clk_dividido
);

    reg [31:0] contador;

	 //base = 50.000.000
    parameter DIVISAO = 25000000; 

    always @(posedge clk_50mhz) begin
        if (contador == DIVISAO - 1) begin
            contador <= 0;
            clk_dividido <= ~clk_dividido; // Inverte o estado do novo clock
        end else begin
            contador <= contador + 1;
        end
    end

endmodule