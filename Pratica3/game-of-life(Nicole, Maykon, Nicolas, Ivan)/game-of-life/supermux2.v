module supermux2(
    input clk,
    input reset,
    input grid_bit,    
    input proc,        
    input finished,    
    input valid_bit,
    input tick,
    output reg s
);

    reg [4095:0] buffer_A, buffer_B;
    reg lendo_B;
    reg [12:0] rcv_counter;  // 0..4095
    reg [13:0] write_counter;  // 0..122
    reg feeding;

    always @(posedge clk) begin
        if (reset) begin
            buffer_A <= 0; buffer_B <= 0;
            lendo_B <= 0;
            rcv_counter <= 0;
            write_counter <= 0;
            feeding <= 0;
            s <= 0;
        end else if (!finished) begin
            buffer_A <= {grid_bit, buffer_A[4095:1]};
        end else begin
            // -----ENVIO -----
            if (tick) begin
                feeding <= 1;
                write_counter <= 0;
                rcv_counter <= 0;
            end
            if (feeding) begin
                // Envia dados do buffer atual (posição 0 primeiro)
                if (write_counter < 4096) begin  // isso manda... 0 a 99 bits. Quando é 100, não manda
                    s <= (!lendo_B) ? buffer_A[write_counter] : buffer_B[write_counter];
                end else begin
                    s <= 1'b0;   // flush com zeros
                end
                if (write_counter >= 4227) feeding <= 0;  // teoricamente, o certo é 23 bits para limpar o pipeline inteiro (no caso do 64, 131 estagios)
                write_counter <= write_counter + 1;
            end else begin
                s <= 0;
            end

            // -------RECEBIMENTO----------
            if (valid_bit) begin
                if (!lendo_B)
                    buffer_B <= {proc, buffer_B[4095:1]};
                else
                    buffer_A <= {proc, buffer_A[4095:1]};
                    
                if (rcv_counter >= 4095) begin
                    rcv_counter <= 0;
                    lendo_B <= ~lendo_B;   // troca os buffers
                end else
                    rcv_counter <= rcv_counter + 1;
            end
        end
    end
endmodule