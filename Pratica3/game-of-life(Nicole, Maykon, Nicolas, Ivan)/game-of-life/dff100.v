module dff100(clk, inp, out);

	input clk;
	input [99:0] inp;
	output reg [99:0] out;
	
	
	always@(posedge clk) begin
		out <= inp;
		
	end
	

endmodule