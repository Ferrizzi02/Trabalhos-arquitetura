module kernelLife (
    input clk,
    input reset,
    input tick,
    input [2:0] a, // Recebe [9..7] do Shift Register 3 (Topo da tela)
    input [2:0] b, // Recebe [9..7] do Shift Register 2 (Meio)
    input [2:0] c, // Recebe [2..0] do Shift Register 1 (Base da tela)
    output res, 
    output reg en,
    output led,
    output led_proc
);

    reg [12:0] contador; 
    reg rodando;
    reg led_armadilha;
    reg led_pro;
     
    reg [5:0] pixel_x;
    reg [5:0] pixel_y;

    wire [2:0] a_rev, b_rev, c_rev;

    // Como os fios a, b e c já estão ligados nas linhas certas no Top Level,
    // não precisamos mais cruzar a linha 'a' com a 'c'. Apenas consertamos
    // a esquerda/direita que o Shift Register inverteu:
    assign a_rev = {a[0], a[1], a[2]}; 
    assign b_rev = {b[0], b[1], b[2]}; 
    assign c_rev = {c[0], c[1], c[2]}; 


    // APLICAÇÃO DAS MÁSCARAS DE BORDA 

    wire [2:0] a_mask, b_mask, c_mask;

    assign a_mask[2] = (pixel_x == 0 || pixel_y == 0) ? 1'b0 : a_rev[2];
    assign a_mask[1] = (pixel_y == 0)                  ? 1'b0 : a_rev[1];
    assign a_mask[0] = (pixel_x == 63 || pixel_y == 0) ? 1'b0 : a_rev[0];

    assign b_mask[2] = (pixel_x == 0 ? 1'b0 : b_rev[2];
    assign b_mask[1] = b_rev[1]; // Centro
    assign b_mask[0] = (pixel_x == 63 ? 1'b0 : b_rev[0];

    assign c_mask[2] = (pixel_x == 0 || pixel_y == 63) ? 1'b0 : c_rev[2];
    assign c_mask[1] = (pixel_y == 63 ? 1'b0 : c_rev[1];
    assign c_mask[0] = (pixel_x == 63 || pixel_y == 63) ? 1'b0 : c_rev[0];


    // LÓGICA DO JOGO DA VIDA
    wire [3:0] sumBits = a_mask[0] + a_mask[1] + a_mask[2] + 
                         b_mask[0] + b_mask[2] + 
                         c_mask[0] + c_mask[1] + c_mask[2];

    assign res = (sumBits == 4'd3) || (b_mask[1] == 1'b1 && sumBits == 4'd2);


    // LÓGICA DE CONTROLE E MÁQUINA DE ESTADOS
    always @(posedge clk) begin
        if (reset) begin
            contador <= 13'd0;
            pixel_x <= 6'd0;
            pixel_y <= 6'd0;
            en <= 1'b0;
            rodando <= 1'b0;
            led_armadilha <= 1'b0;
            led_pro <= 1'b0;
        end else begin
            
            if (en == 1'b1) begin
                led_armadilha <= 1'b1; 
            end
            if (res == 1'b1) begin
                led_pro <= 1'b1;
            end

            if (tick && !rodando) begin
                rodando <= 1'b1;
                contador <= 13'd0; 
                pixel_x <= 6'd0;
                pixel_y <= 6'd0;
                en <= 1'b0;
            end else if (rodando) begin
                contador <= contador + 1'b1;  
 
                if (contador >= 13'd66 && contador < 13'd4162) begin  // mudei aq  (112 a 114 ) 111 (tem que ser min valor + tam da imagem) 
                    en <= 1'b1; // pixels validos
                    
                    if (pixel_x == 6'd63) begin // Fim da linha
                        pixel_x <= 6'd0;
                        pixel_y <= pixel_y + 1'b1;
                    end else begin
                        pixel_x <= pixel_x + 1'b1;
                    end
                end else begin
                    en <= 1'b0;
                end

                if (contador == 13'd4163) begin  // era 113 // Final +1
                    rodando <= 1'b0; 
                end
            end else begin
                en <= 1'b0;
            end
            
        end
    end
    
    assign led = led_armadilha;
    assign led_proc = led_pro;

endmodule