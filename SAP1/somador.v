module somador(
	input[7:0] a_in,
	input[7:0] b_in,
	input sub,
	output[7:0] out
);

assign out = (sub) ? a_in-b_in : a_in+b_in;

endmodule

