module GridLoader(
    input clk_game, reset, 
    cel_serial,         // célula entrando
    shift_enable,
	 output  
    life_grid_ready,    // avisa quando os 100 bits estão prontos
    output [99:0] life_grid           // saída paralela de 100 bits
);


    reg [99:0] life_grid_reg;
    reg [6:0] cell_idx;
    
    assign life_grid_ready = (cell_idx == 7'd99);
    assign life_grid = life_grid_reg;
    
    always @(posedge clk_game or posedge reset) begin
        if (reset) begin
            life_grid_reg <= 100'b0;
            cell_idx <= 7'd0;
        end else if (shift_enable) begin
            life_grid_reg[cell_idx] <= cel_serial;
            if (cell_idx == 7'd99)
                cell_idx <= 7'd0;
            else
                cell_idx <= cell_idx + 1;
        end
    end
endmodule