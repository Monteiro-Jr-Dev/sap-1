module SAP1_integrado(
	input CLK,
	output cp_inc_test
);

reg[7:0] barramento;

wire rst;
wire hlt;
wire clk;
wire[7:0] ri_out;
wire cp_inc;
wire cp_enable;
wire[7:0] cp_out;
wire rem_load;
wire mem_enable;
wire[7:0] mem_out;
wire reg_a_load;
wire reg_a_enable;
wire[7:0] reg_a_out;
wire reg_b_load;
wire[7:0] reg_b_out;
wire somador_sub;
wire somador_enable;
wire[7:0] somador_out;
wire ri_load;
wire ri_enable;


// Seleciona o dado que vai ser carregado no barramento com base nos sinais de ENABLE
always @(*) begin
	if (ri_enable) begin
		barramento = ri_out;
	end else if (somador_enable) begin
		barramento = somador_out;
	end else if (reg_a_enable) begin
		barramento = reg_a_out;
	end else if (mem_enable) begin
		barramento = mem_out;
	end else if (cp_enable) begin
		barramento = cp_out;
	end else begin
		barramento = 8'b0;
	end
	
end

controlador controlador(
	.clk(clk),
	.rst(rst),
	.opcode(ri_out[7:4]), 		// Passa apenas os 4 dígitos do opcode
	.out( 						// Recebe a flag dos sinais de controle
	{
		hlt,
		cp_inc,
		cp_enable,
		rem_load,
		mem_enable,
		ri_load,
		ri_enable,
		reg_a_load,
		reg_a_enable,
		reg_b_load,
		somador_sub,
		somador_enable
	})
);

clock clock(
	.hlt(hlt),
	.clk_in(CLK),
	.clk_out(clk)
);

contador_programa contador_programa(
	.clk(clk),
	.rst(rst),
	.inc(cp_inc),
	.out(cp_out)
);

memoria memoria(
	.clk(clk),
	.rst(rst),
	.load(rem_load),
	.barramento(barramento),
	.out(mem_out)
);

registrador_dados registrador_dados_a(
	.clk(clk),
	.rst(rst),
	.load(reg_a_load),
	.barramento(barramento),
	.out(reg_a_out)
);

registrador_dados reg_b(
	.clk(clk),
	.rst(rst),
	.load(reg_b_load),
	.barramento(barramento),
	.out(reg_b_out)
);

somador somador(
	.a_in(reg_a_out),
	.b_in(reg_b_out),
	.sub(somador_sub),
	.out(somador_out)
);

registrador_dados registrador_instrucao(
	.clk(clk),
	.rst(rst),
	.load(ri_load),
	.barramento(barramento),
	.out(ri_out)
);

endmodule

