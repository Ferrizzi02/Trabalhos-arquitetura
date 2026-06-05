module supermux(
    input clk,
    input reset,
    input grid_bit,      // Semente inicial
    input proc_bit,      // Pixel processado que acaba de sair do kernel
    input finished,      // Sinal (1) que indica que a semente inicial acabou
    input valid_proc,    // (IMPORTANTE) Sinal que deve ser 1 quando o proc_bit for válido para ser salvo
    output reg s         // Bit que vai pro estágio
);

    // Nossos 2 buffers de 100 posições de 1 bit cada
    reg buffer_A [99:0];
    reg buffer_B [99:0];
    
    // Contadores independentes
    reg [6:0] read_counter;
    reg [6:0] write_counter;
    
    // Flag que diz qual buffer estamos LENDO no momento
    // 0 = Lendo do A (então guardamos no B)
    // 1 = Lendo do B (então guardamos no A)
    reg lendo_B; 

    // 1. LÓGICA DE SAÍDA (O MUX E A LEITURA)
    always @(*) begin
        if (!finished) begin
            // Fase inicial: passa a semente direto
            s = grid_bit; 
        end else begin
            // Fase de Jogo: acessa o buffer correto usando o contador
            if (lendo_B == 1'b0)
                s = buffer_A[read_counter];
            else
                s = buffer_B[read_counter];
        end
    end

    // 2. LÓGICA DE CONTROLE (CONTADORES E ESCRITA)
    always @(posedge clk) begin
        if (reset) begin
            read_counter <= 0;
            write_counter <= 0;
            lendo_B <= 0;
        end else begin
            
            // --- LÓGICA DE ESCRITA (Guardando no outro buffer) ---
            // Só guarda se o bit processado for válido
            if (valid_proc) begin
                // Se ainda estamos passando a semente inicial (!finished)
                // OU se estamos lendo do B, então devemos guardar no A!
                if (!finished || lendo_B == 1'b1)
                    buffer_A[write_counter] <= proc_bit;
                else
                    buffer_B[write_counter] <= proc_bit; // Caso contrário, guarda no B
                    
                // Avança o contador de escrita e zera ao chegar em 99
                if (write_counter == 99)
                    write_counter <= 0;
                else
                    write_counter <= write_counter + 1;
            end
            
            // --- LÓGICA DE LEITURA (Avançando o contador) ---
            // Só começamos a ler dos buffers quando a semente acabar
            if (finished) begin
                if (read_counter == 99) begin
                    read_counter <= 0;
                    // Terminou de enviar um grid de 100 bits pro kernel? 
                    // Inverte os buffers! O que era escrita vira leitura.
                    lendo_B <= ~lendo_B;
                end else begin
                    read_counter <= read_counter + 1;
                end
            end
            
        end
    end

endmodule