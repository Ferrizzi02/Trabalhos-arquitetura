module Router(input clk, rst,  east_in, west_in, north_in, south_in, processor_in, output east_out, west_out, north_out, south_out, processor_out);

// Tamanho do buffer é a mínimo de bytes para o processamento?

// Problema de semáforo
// Ci, Co ?
// Arbiter

// Uma Network-on-Chip é composta por três elementos básicos: roteador, interface e links

// Topologia de mesh
// Interface de rede
//  chave crossbar
/* Para definição das conexões que devem ser realizadas, é
necessário um Árbitro. A função principal deste mecanismo de arbitragem está na
solução de conflitos na utilização da chave crossbar e, por conseqüência, na liberação
de pacotes dos buffers de entrada. */ 


/* Rota */ 

// Cada nó da mesh tem uma posição (x, y) 
// Ent sai de (xi,yi) para (xf,yf)
// Essa informação precisa estar no header do pacote
// IMPORTANTE: Nem todos os Nós vão processar... Alguns só encaminham os pacotes


/* Processamento */ 

// Cada Roteador ta ligado a uma unidade de processamento 

// Buffer da unidade PE tem que ser do tamanho do mínimo de bytes necessários para processamento da imagem.
// Local port to PE... 
// Router pode ser genérico, PE pode ter seletor max e min
// Acho que o arbiter resolve isso pra gente ent...

// Header size é  !! 6 !! , porque preciso de 4 bits pra representar 16 posicoes diferentes, e dai mais 2 bits para informar estado (max, min, transporte)

/*
0000 -> [0][0]
0001 -> [0][1]
0010 -> [0][2]
0011 -> [0][3]
0100 -> [1][0]
..............
1111 -> [3][3]
*/ 


//IN -> PE_enable ? -> PE_IN -> PE_OUT -> OUT : -> OUT 
// Pacotes de 32 bits
// Pacote:  DATA 24 bits (pos_tela + pixel) | HEADER   estado + (X_dest, Y_Dest) (8 bits)

// Adicionar outros localParam pra delimitar os bits dos pacotes

localparam IDLE       = 3'd0,
           RECV_HDR   = 3'd1,  // Recebendo header (6-8 bits)
           RECV_DATA  = 3'd2,  // Recebendo payload (24 bits)
           ROUTE_DEC  = 3'd3,  // Decidindo rota/PE
           TO_PE      = 3'd4,  // Enviando para Processador
           FORWARD    = 3'd5,  // Encaminhando para próximo router
           WAIT_ACK   = 3'd6;  // Opcional: handshake
			  
// === DEFINIÇÕES DO PACOTE (32 bits totais) ===
localparam PKG_SIZE = 32;

// Delimitadores físicos (opcional, depende do enlace)
localparam START_DELIM = 8'hA5;
localparam END_DELIM   = 8'h5A;

// Estrutura lógica do payload (24 bits de dados + 6 bits de header + 2 bits de controle = 32 bits)
localparam HDR_STATE_LSB = 0;
localparam HDR_STATE_MSB = 1;           // 2 bits: 00=none, 01=min, 10=max, 11=reserved
localparam HDR_DEST_X_LSB = 2;
localparam HDR_DEST_X_MSB = 5;          // 4 bits: X destino (0-15)
localparam HDR_DEST_Y_LSB = 6;
localparam HDR_DEST_Y_MSB = 9;          // 4 bits: Y destino (0-15)
localparam HDR_RESERVED   = 10:15;      // 6 bits reservados/futuro

localparam DATA_PIXEL_LSB = 16;
localparam DATA_PIXEL_MSB = 23;         // 8 bits: valor do pixel
localparam DATA_POS_X_LSB = 24;
localparam DATA_POS_X_MSB = 27;         // 4 bits: X da tela
localparam DATA_POS_Y_LSB = 28;
localparam DATA_POS_Y_MSB = 31;         // 4 bits: Y da tela

// Estados do processamento
localparam OP_NONE = 2'b00;
           OP_MIN  = 2'b01;
           OP_MAX  = 2'b10;
           OP_RSV  = 2'b11;


reg [PKG_SIZE:0] east_in_buf; 
reg [PKG_SIZE:0] west_in_buf ;
reg [PKG_SIZE:0] north_in_buf ;
reg [PKG_SIZE:0] south_in_buf ;
reg [PKG_SIZE:0] out_temp;
reg [3:0] dest;


/* Arbiter */ 
// Não Vamos precisar de arbiter porque só tem 1 entrada por vez!!

always @(posedge clk) begin
	if (rst)
		out_temp = 16'b0;
	else begin
		if (east_in) 
			east_in_buf <= {east_in_buf[PKG_SIZE-1:0], east_in};
		else
		if (west_in) 
			west_in_buf <= {west_in_buf[PKG_SIZE-1:0], west_in};
		else
		if (north_in) 
			north_in_buf <= {north_in_buf[PKG_SIZE-1:0], north_in};
		else
		if (south_in) 
			south_in_buf <= {south_in_buf[PKG_SIZE-1:0], south_in};
		else
	end
	
endmodule
		