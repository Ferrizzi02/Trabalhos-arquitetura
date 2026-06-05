module diffKernel (clk, a, b, c, sel, res);
	input clk, sel;
	input [2:0] a, b, c;
	output res;
	
	assign res = sel ? (a[2] - a[0]) : (a[0] - c[0]);
	
endmodule
	