module LifeToVGAMono3(
    input clk,
    input reset,
    input vs,
    input life_bit,    
    input bit_ready,   // Sinal 'en' que vem do kernel
    input enable,      // O "tick" do jogo 
    input finished,    // Sinal que avisa que a inicialização acabou
    input [4095:0] original, // Semente
    input [9:0] vga_x,
    input [9:0] vga_y,
    output reg pixel_out,
	 output pendente_out
);

    reg [4095:0] shift_buffer;
    reg [4095:0] frame_buffer;
    reg [4095:0] grid_estavel;
    reg [12:0] bit_counter; // conta até 4096
    reg pendente; 

    wire [6:0] col_idx = vga_x[9:3];
    wire [6:0] row_idx = vga_y[9:3];
    wire [11:0] cell_addr = (row_idx * 12'd64) + col_idx; // row idx + size row

    always @(posedge clk) begin
        if (reset) begin
            shift_buffer <= 4096'b0;
            frame_buffer <= 4096'b0;
            grid_estavel <= 4096'b0;
            bit_counter <= 13'd0;
            pendente <= 1'b0;
        end else begin
            
            // 1. LÓGICA DE EXIBIÇÃO E ATUALIZAÇÃO DO TABULEIRO
            if (!finished) begin
                // Enquanto não terminar de inicializar, exibe a semente original
                grid_estavel <= original; 
                pendente     <= 1'b0;
            end else if (enable && pendente) begin
                grid_estavel <= frame_buffer;
                pendente     <= 1'b0; // Consome o frame calculado
            end

            // 2. LÓGICA DE RECEBIMENTO DO PIPELINE (CONSTRUÇÃO DO PRÓXIMO FRAME)
            if (bit_ready) begin
                shift_buffer <= {life_bit, shift_buffer[4095:1]};

                if (bit_counter == 13'd4095) begin // Recebe 4096 bits
                    bit_counter <= 13'd0;
                    frame_buffer <= {life_bit, shift_buffer[4095:1]};
                    pendente     <= 1'b1; 
                end else begin
                    bit_counter <= bit_counter + 1;
                end
            end
        end
    end

    // 3. SELETOR DE PÍXEL PARA O VIZUALIZADOR VGA
    always @(posedge clk) begin
        if (reset) begin
            pixel_out <= 1'b0;
        end else if (row_idx < 64 && col_idx < 64) begin
            pixel_out <= grid_estavel[cell_addr];
        end else begin
            pixel_out <= 1'b0;
        end
    end
	 assign pendente_out = pendente; 

endmodule