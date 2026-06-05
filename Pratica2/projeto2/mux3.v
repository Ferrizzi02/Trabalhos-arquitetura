module mux3(a, b, c, sel, s);
	input a, b, c;
	input [1:0] sel;
	output reg s;
	

	
	always @(*)
	begin
		case (sel)
			2'b00: s = a;
			2'b01: s = b;
			2'b11: s = c;
		endcase
	end
	//assign s = sel? a : b;
	
endmodule
	