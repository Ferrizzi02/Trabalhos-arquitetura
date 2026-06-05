module depacketizer_buffer (
    input wire clk,
    input wire rst,
    input wire [31:0] processor_out,        
    input wire processor_out_valid,         
                    
    input wire [7:0] vga_read_address,      // Endereço para posicionar no VGA {VGA_Y, VGA_X}
    
    output reg vga_pixel_out                
);
    
    wire pixel_data;
    wire write_enable;

    // Desempacotador
    assign write_enable = processor_out_valid;

    // Leitura pelo VGA
    always @(posedge clk) begin
			if (write_enable)
			  // Lê 1 bit e envia para o VGA
			  vga_pixel_out <= processor_out[23];
			else
				 vga_pixel_out <= 1'b0;
    end

endmodule