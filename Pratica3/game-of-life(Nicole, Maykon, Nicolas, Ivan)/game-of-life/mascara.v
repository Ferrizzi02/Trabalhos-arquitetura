module mascara (altura, largura, pixel);
	input [9:0] altura, largura;
	output reg pixel;
	
	always@(*) begin
		if (largura > 'd255 || altura > 'd127)
			pixel = 1'b0;
		else
			pixel = 1'b1;
	end
endmodule