module packetizer (
	input wire clk, rst,
	
	// Dados sobre a imagem
	input wire pixel,  // Valor do pixel
	// DEPRECATED input wire [3:0] pos_x, pos_y,  // X e Y da tela
	
	// Dados de Roteamento e Controle
	// DEPRECATED input wire [3:0] dest_x, dest_y,  // Roteador destino (coord X e Y)
	input wire [1:0] dest_x, dest_y,  // Roteador destino (coord X e Y)
	input wire [1:0] filter_type,  // 00=none, 01=min, 10=max, 11=reserved
	
	// === Handshake ===
   // Pulso de 1 ciclo vindo da aplicação dizendo: "Pode empacotar e enviar!"
   input wire send_req,  // será um switch
	
	// Saídas para o roteador
	output reg [6:0] package,
   output reg package_valid
);

	always @(posedge clk) begin
		if (rst) begin
			package <= 7'b000000;
			package_valid <= 1'b0;
			
		end else begin
		// Quando solicitado...
			if (send_req) begin
				// DEPRECATED package <= {pos_y, pos_x, pixel, 13'b0000000000000, dest_y, dest_x, filter_type};
				package <= {pixel, dest_y, dest_x, filter_type};
				package_valid <= 1'b1;
				
			end else begin
				// Sem dados para passar
				package_valid <= 1'b0;
				
			end
		end
	end
endmodule