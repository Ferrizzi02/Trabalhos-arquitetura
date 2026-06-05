module mascara (altura, largura, pixel);
	input [9:0] altura, largura;
	output reg pixel;
	
	always@(*) begin
		if (altura > 'd255 || largura > 'd127)
			pixel = 1'b0;
		else
			pixel = 1'b1;
	end
endmodule