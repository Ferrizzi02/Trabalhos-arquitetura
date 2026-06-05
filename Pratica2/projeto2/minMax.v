module minMax (clk, a, b, c, sel, res);
	input clk, sel;
	input [2:0] a, b, c;
	output res;
	
	assign res = sel ? (|{a, b, c}) : (&{a, b, c});
	
endmodule
	