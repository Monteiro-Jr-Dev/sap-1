# SAP-1 em FPGA

Implementação em Verilog de um computador **SAP-1 (Simple As Possible 1)** funcional para FPGA, desenvolvida para a disciplina de Sistemas Embarcados do Instituto Federal Fluminense (IFF).

O SAP-1 é um computador didático de 8 bits descrito no livro *Digital Computer Electronics* de Malvino e Brown, amplamente utilizado no ensino de arquitetura de computadores.

## Arquitetura

O computador é organizado em torno de um barramento de 8 bits que interliga todos os módulos:

| Módulo | Arquivo | Descrição |
|---|---|---|
| Clock | `clock.v` | Gera o clock do sistema; para a execução ao receber o sinal `HLT` |
| Contador de Programa | `contador_programa.v` | PC de 4 bits — endereça até 16 posições de memória |
| Memória | `memoria.v` | RAM de 16 bytes |
| Registrador de Dados | `registrador_dados.v` | Usado como Registrador A, Registrador B e Registrador de Instrução |
| Somador | `somador.v` | Somador/subtrator de 8 bits combinacional |
| Controlador | `controlador.v` | Unidade de controle — gera os 12 sinais de controle do barramento |
| Top-level | `SAP1_integrado.v` | Integração de todos os módulos |

## Conjunto de Instruções

Cada instrução tem 8 bits: os 4 bits mais significativos são o opcode e os 4 menos significativos são o operando (endereço de memória).

| Opcode | Mnemônico | Operação |
|---|---|---|
| `0000` | `LDA` | Carrega valor da memória no Registrador A |
| `0001` | `ADD` | Soma valor da memória ao Registrador A |
| `0010` | `SUB` | Subtrai valor da memória do Registrador A |
| `1111` | `HLT` | Para a execução |

## Ciclo de Execução

Cada instrução é executada em **6 etapas** (microoperações):

1. CP → Barramento → REM *(busca do endereço)*
2. PC = PC + 1 *(incremento)*
3. MEM → Barramento → RI *(busca da instrução)*
4. RI → Barramento → REM *(decodificação/busca do operando)*
5. MEM → Registrador B ou A *(busca do dado)*
6. Somador → Registrador A *(execução, quando aplicável)*

## Simulação

O projeto inclui testbench (`SAP1_test_bench.v`) e waveforms (`.vwf`) para verificação funcional via Quartus.

## Ferramentas

- **Linguagem:** Verilog
- **EDA:** Intel Quartus Prime

