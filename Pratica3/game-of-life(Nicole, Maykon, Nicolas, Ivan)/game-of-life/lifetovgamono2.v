module LifeToVGAMono2(
    input clk,
    input reset,
    input vs,
    input life_bit,    // Substitui o life_grid[99:0]
    input valid_bit,   
    input [9:0] vga_x,
    input [9:0] vga_y,
    output reg pixel_out
);

    reg [99:0] shift_buffer;
    reg [99:0] frame_buffer;
    reg [99:0] grid_estavel;
    
    reg [6:0] bit_counter;
    reg pendente;
    
    wire [4:0] col_idx = vga_x[9:5];
    wire [4:0] row_idx = vga_y[9:5];
    wire [6:0] cell_addr = (row_idx * 10) + col_idx;

    always @(posedge clk) begin
        if (reset) begin
            shift_buffer <= 100'b0;
            frame_buffer <= 100'b0;
            grid_estavel <= 100'b0;
            bit_counter <= 7'd0;
            pendente <= 1'b0;
        end else begin
            
            // 1. Lógica de Atualização da Tela (V-Sync)
            if (pendente && vs) begin
                grid_estavel <= frame_buffer;
                pendente <= 1'b0;
            end
            
            // 2. Lógica de Recebimento e Contagem dos Bits
            if (valid_bit) begin
                shift_buffer <= {shift_buffer[98:0], life_bit};
                
                if (bit_counter == 7'd99) begin
                    bit_counter <= 7'd0;
                    frame_buffer <= {shift_buffer[98:0], life_bit};
                    pendente <= 1'b1;
                end else begin
                    bit_counter <= bit_counter + 1;
                end
            end
            
        end
    end
    
	 // Janelamento
    always @(posedge clk) begin
        if (reset) begin
            pixel_out <= 1'b0;
        end else if (row_idx < 10 && col_idx < 10) begin
            pixel_out <= grid_estavel[cell_addr];
        end else begin
            pixel_out <= 1'b0;
        end
    end

endmodule