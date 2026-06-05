module pathSelector(
	input x1, x0, y1, y0,
	output [1:0] destX, output [1:0] destY);
	
	assign destX = {x1, x0};
	assign destY = {y1, y0};

endmodule