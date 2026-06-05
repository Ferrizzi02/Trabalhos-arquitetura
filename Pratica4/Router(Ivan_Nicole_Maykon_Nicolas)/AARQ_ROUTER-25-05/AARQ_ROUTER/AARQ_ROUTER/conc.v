module conc (a, b, con);
	input [9:0] a, b;
	output [14:0] con;
	
	assign con = {a[6:0], b[7:0]};
endmodule