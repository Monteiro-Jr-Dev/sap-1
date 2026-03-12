module registrador_dados(
	input clk,
	input rst,
	input load,
	input[7:0] barramento,
	output[7:0] out
);

reg[7:0] reg_dados;

always @(posedge clk, posedge rst) begin
	if (rst) begin
		reg_dados <= 8'b0;
	end else if (load) begin
		reg_dados <= barramento;
	end
end

assign out = reg_dados;

endmodule

