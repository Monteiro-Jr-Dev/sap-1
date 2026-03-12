module contador_programa(
	input clk,
	input rst,
	input inc,
	output[7:0] out
);

reg[3:0] cont_prog;

always @(posedge clk, posedge rst) begin
	if (rst) begin
		cont_prog <= 4'b0;
	end else if (inc) begin
		cont_prog <= cont_prog + 1;
	end
end

assign out = cont_prog;

endmodule

