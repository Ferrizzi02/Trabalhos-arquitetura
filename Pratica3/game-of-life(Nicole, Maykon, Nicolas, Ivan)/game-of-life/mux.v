module mux(a, b, sel, s);
	input a, b, sel;
	output s;
	
	assign s = sel? a : b;
	
endmodule
	