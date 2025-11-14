# ============================================================
#     Script de simulação para o driver PS/2
#     ModelSim / QuestaSim
#     Arquivos:
#       ps2_driver_pkg.vhd
#       ps2_driver.vhd
#       ps2_driver_tb.vhd
# ============================================================

# Limpa tudo
vlib work
vmap work work

# ------------------------------------------------------------
# Compilar pacote
# ------------------------------------------------------------
vcom -2008 ps2_driver_pkg.vhd

# ------------------------------------------------------------
# Compilar DUT
# ------------------------------------------------------------
vcom -2008 ps2_driver.vhd

# ------------------------------------------------------------
# Compilar Testbench
# ------------------------------------------------------------
vcom -2008 ps2_driver_tb.vhd

# ------------------------------------------------------------
# Start simulation
# ------------------------------------------------------------
vsim -voptargs=+acc work.ps2_driver_tb

# ------------------------------------------------------------
# Adicionar sinais ao Wave
# ------------------------------------------------------------

# Clocks e reset
add wave -divider "Clocks e Reset"
add wave sim:/ps2_driver_tb/clock_in
add wave sim:/ps2_driver_tb/clock_ps2
add wave sim:/ps2_driver_tb/reset_in

# Entradas do protocolo
add wave -divider "Protocolo PS/2 (Entrada)"
add wave sim:/ps2_driver_tb/data_ps2

# Saídas do driver
add wave -divider "Saídas do Driver"
add wave -radix hex sim:/ps2_driver_tb/data_p
add wave sim:/ps2_driver_tb/data_p_en

# ------------------------------------------------------------
# Sinais internos do DUT (instanciado como 'dut')
# ------------------------------------------------------------
add wave -divider "Internos do Driver"
add wave -radix hex sim:/ps2_driver_tb/dut/shift_reg
add wave sim:/ps2_driver_tb/dut/state
add wave sim:/ps2_driver_tb/dut/bit_count
add wave sim:/ps2_driver_tb/dut/parity_bit
add wave sim:/ps2_driver_tb/dut/clk_ps2_sync
add wave sim:/ps2_driver_tb/dut/clk_ps2_prev

# ------------------------------------------------------------
# Rodar simulação
# ------------------------------------------------------------
run -all
