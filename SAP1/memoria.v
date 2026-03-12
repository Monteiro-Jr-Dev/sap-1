module memoria(
	input clk,
	input rst,
	input load,
	input[7:0] barramento,
	output[7:0] out
);

reg[3:0] rem;
reg[7:0] banco_memoria[0:15]; // Memoria 16x8

// Ler o programa em um arquivo e carrega na memoria
initial begin
	$readmemh("C:/Users/valmi/Documents/Quartus/SAP1_P2_SE/codigo_teste/codigo_teste_01.dat", banco_memoria);
end



always @(posedge clk, posedge rst) begin
	if (rst) begin
		rem <= 4'b0;
	end else if (load) begin
		rem <= barramento[3:0];
	end
end

assign out = banco_memoria[rem];

endmodule

