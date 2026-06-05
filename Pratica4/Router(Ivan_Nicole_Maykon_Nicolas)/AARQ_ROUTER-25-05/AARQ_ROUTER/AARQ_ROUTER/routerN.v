module routerN #(
    // Parâmetros para identificar a posição deste roteador na malha
    parameter CURRENT_X = 2'd0,
    parameter CURRENT_Y = 2'd0
)
(
	input wire clk, rst,
	input wire [6:0] east_in, west_in, north_in, south_in,
	input wire east_in_valid, west_in_valid, north_in_valid, south_in_valid, processor_in_valid, processor_in,
	
	output reg [6:0] east_out, west_out, north_out, south_out, 
	output reg processor_out,
	output reg east_out_valid, west_out_valid, north_out_valid, south_out_valid, processor_out_valid
);

	// === DEFINIÇÕES DO PACOTE (32 bits totais) ===
	localparam PKG_SIZE = 7;
	
	reg [PKG_SIZE-1:0] package;
	reg hasAddr;
	//reg [1:0] filter;
	
	
	// Estrutura lógica do payload (24 bits de dados + 6 bits de header + 2 bits de controle = 32 bits)
	localparam HDR_STATE_LSB = 0;
	localparam HDR_STATE_MSB = 1;           // 2 bits: 00=none, 01=min, 10=max, 11=reserved
	localparam HDR_DEST_X_LSB = 2;
	localparam HDR_DEST_X_MSB = 3;          // 2 bits: X destino (0-15)
	localparam HDR_DEST_Y_LSB = 4;
	localparam HDR_DEST_Y_MSB = 5;          // 2 bits: Y destino (0-15)
	//localparam HDR_RESERVED = 10:15;      // 6 bits reservados/futuro

	//localparam DATA_PIXEL_LSB = 16;         
	//localparam DATA_PIXEL_MSB = 22;         // 7 bits reservados/futuro [22:16]
	//localparam DATA_PIXEL_LSB = 23; 			// 1 bit: valor do pixel
	//localparam DATA_POS_X_LSB = 24;
	//localparam DATA_POS_X_MSB = 27;         // 4 bits: X da tela
	//localparam DATA_POS_Y_LSB = 28;
	//localparam DATA_POS_Y_MSB = 31;         // 4 bits: Y da tela
	
	// Recebimento de dados
	always @(*) begin
		hasAddr = 1'b1;
		
		if (east_in_valid) 
			package = east_in;
		else
		if (west_in_valid) 
			package = west_in;
		else
		if (north_in_valid) 
			package = north_in;
		else
		if (south_in_valid) 
			package = south_in;
		else
		if (processor_in_valid) 
			package[6] = processor_in;
			
		else begin
		// Sem dados :P
			package = 7'b0;
			hasAddr = 1'b0;
		end
	end
	
	// Roteamento XY
	// Preciso pegar o endereço do pacote para verificar para onde ele quer ir
	reg [1:0] addrX, addrY;
	
	always @(posedge clk) begin
		if (rst) begin
			east_out <= 7'b0;
			west_out <= 7'b0;
			north_out <= 7'b0;
			south_out <= 7'b0;
			processor_out <= 7'b0;
			
			// Bits de validade: indicam pro resto do mesh e o processador se eles devem ou não receber dados
			east_out_valid <= 1'b0;
         west_out_valid <= 1'b0;
         north_out_valid <= 1'b0;
         south_out_valid <= 1'b0;
         processor_out_valid <= 1'b0;
			//filter <= package[HDR_STATE_MSB:HDR_STATE_LSB];
		end
			
		else begin
			// Antes de buscar o endereço precisa limpar
			east_out_valid <= 1'b0;
         west_out_valid <= 1'b0;
         north_out_valid <= 1'b0;
         south_out_valid <= 1'b0;
         processor_out_valid <= 1'b0;
			//filter <= package[HDR_STATE_MSB:HDR_STATE_LSB];
			
			if (!processor_in_valid) begin
					processor_out <= package[6];
					processor_out_valid <= 1'b1;
			end
			
			if (hasAddr) begin
				// Eixo X
				addrX = package[HDR_DEST_X_MSB:HDR_DEST_X_LSB];
				// Eixo Y
				addrY = package[HDR_DEST_Y_MSB:HDR_DEST_Y_LSB];
				
				// Se o X atual é maior, vai para a direita
				if (addrX > CURRENT_X) begin
					east_out <= package;
					east_out_valid <= 1'b1;
				end
				
				// Se o X é menor, vai para a esquerda
				else if (addrX < CURRENT_X) begin
					west_out <= package;
					west_out_valid <= 1'b1;
				end
				
				// Se o X for igual, procura o endereço em Y
				// Se o Y for maior, sobe
				else if (addrY > CURRENT_Y) begin
					north_out <= package;
					north_out_valid <= 1'b1;
				end
				
				// Se o Y for menor, desce ("o de cima sobre e o de baixo desce")
				else if (addrY < CURRENT_Y) begin
					south_out <= package;
					south_out_valid <= 1'b1;
				end
					
				else begin
					// pixel = package[6];
					processor_out <= package[6];
					processor_out_valid <= 1'b1;
					//filter_out <= package[HDR_STATE_MSB:HDR_STATE_LSB];
				end		
		end
		
			
		end
	end

endmodule