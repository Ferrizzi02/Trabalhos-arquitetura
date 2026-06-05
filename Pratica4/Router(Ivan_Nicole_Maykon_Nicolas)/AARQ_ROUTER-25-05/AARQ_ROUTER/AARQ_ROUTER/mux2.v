module mux2(input q, input nq, input sel, output out);

	assign out = sel ? q : nq;

endmodule