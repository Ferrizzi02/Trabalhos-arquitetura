module minMax (clk, a, b, c, sel, res, valid);
	input clk, sel;
	input [2:0] a, b, c;
	output res;
	output valid;
	
	reg valid2;
	reg res2;
	assign valid = valid2;
	// sel indica se o filtro será passa-altas (1) ou será passa-baixas (0)
	
	always@(posedge clk) begin
		if(res) begin
			valid2 = 1'b0;
			end
		else begin
			res2 = sel ? (|{a, b, c}) : (&{a, b, c});
			valid2 = 1'b1;
		end
	end
	assign res = res2;
	assign valid = valid2;
	
endmodule
	