module controlador(
	input clk,
	input rst,
	input[3:0] opcode,
	output[11:0] out
);

// Flag de 12 bits para os sinais de controle
reg[11:0] flag_controle;

// Posição do bit dos sinais de controle (Não pode ser modificado)
localparam SINAL_HLT       		= 11; // Halt
localparam SINAL_CP_INC    		= 10; // Incrementa o CP
localparam SINAL_CP_ENABLE     	= 9; // Habilita passagem do CP para o Barramento
localparam SINAL_MEM_LOAD  		= 8; // Carrega o endereço no REM
localparam SINAL_MEM_ENABLE    	= 7; // Habilita passagem do Endereço para o Barramento
localparam SINAL_RI_LOAD   		= 6; // Carrega a instrução no RI
localparam SINAL_RI_ENABLE     	= 5; // Habilita passagem da Instrução para o Barramento
localparam SINAL_REG_A_LOAD    	= 4; // Carrega Valor no Registrador A
localparam SINAL_REG_A_ENABLE   = 3; // Habilita passagem do Valor para o Barramento
localparam SINAL_REG_B_LOAD    	= 2; // Carrega Valor no Registrador B
localparam SINAL_ADDER_SUB 		= 1; // Função de subtração do somador
localparam SINAL_ADDER_ENABLE  	= 0; // Habilita passagem do Valor para o Barramento


// declaração dos OPCODES (Não pode ser modificado)
localparam OP_LDA = 4'b0000;
localparam OP_ADD = 4'b0001;
localparam OP_SUB = 4'b0010;
localparam OP_HLT = 4'b1111;


// Controla as etapas da instrução
/*
0 : CP → Barramento & Barramento → REM
1 : CI = CI + 1
2 : Dado(REM) → Barramento & Barramento → RI
3 - 5 : Específico de cada opcode
*/
reg[2:0]  etapa;

// Loop de incremento da etapa
always @(negedge clk, posedge rst) begin
	if (rst) begin
		etapa <= 0;
	end else begin
		etapa <= (etapa + 1) % 6;
		/*
		if (etapa == 5) begin
			etapa <= 0;
		end else begin
			etapa <= etapa + 1;
		end
		*/
	end
end

always @(*) begin
	flag_controle = 12'b0;

	case (etapa)
		0: begin
			// Etapa 0 : CP → Barramento & Barramento → REM
			flag_controle[SINAL_CP_ENABLE] = 1;
			flag_controle[SINAL_MEM_LOAD] = 1;
		end
		1: begin
			// Etapa 1 : CI = CI + 1
			flag_controle[SINAL_CP_INC] = 1;
		end
		2: begin
			// Etapa 2 : Dado(REM) → Barramento & Barramento → RI
			flag_controle[SINAL_MEM_ENABLE] = 1;
			flag_controle[SINAL_RI_LOAD] = 1;
		end

		// Etapa 3 até 5 : Realiza as operações próprias de cada opcode
		3: begin			
			case (opcode)
				OP_LDA: begin
					flag_controle[SINAL_RI_ENABLE] = 1;
					flag_controle[SINAL_MEM_LOAD] = 1;
				end
				OP_ADD: begin
					flag_controle[SINAL_RI_ENABLE] = 1;
					flag_controle[SINAL_MEM_LOAD] = 1;
				end
				OP_SUB: begin
					flag_controle[SINAL_RI_ENABLE] = 1;
					flag_controle[SINAL_MEM_LOAD] = 1;
				end
				OP_HLT: begin
					flag_controle[SINAL_HLT] = 1;
				end
			endcase
		end
		4: begin
			case (opcode)
				OP_LDA: begin
					flag_controle[SINAL_MEM_ENABLE] = 1;
					flag_controle[SINAL_REG_A_LOAD] = 1;
				end
				OP_ADD: begin
					flag_controle[SINAL_MEM_ENABLE] = 1;
					flag_controle[SINAL_REG_B_LOAD] = 1;
				end
				OP_SUB: begin
					flag_controle[SINAL_MEM_ENABLE] = 1;
					flag_controle[SINAL_REG_B_LOAD] = 1;
				end
			endcase
		end
		5: begin
			case (opcode)
				OP_ADD: begin
					flag_controle[SINAL_ADDER_ENABLE] = 1;
					flag_controle[SINAL_REG_A_LOAD] = 1;
				end
				OP_SUB: begin
					flag_controle[SINAL_ADDER_SUB] = 1;
					flag_controle[SINAL_ADDER_ENABLE] = 1;
					flag_controle[SINAL_REG_A_LOAD] = 1;
				end
			endcase
		end
	endcase
end

assign out = flag_controle;

endmodule

