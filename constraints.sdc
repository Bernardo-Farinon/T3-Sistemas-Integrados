# =====================================================
# Constraints - Exemplo básico
# =====================================================

# Clock principal
create_clock -name clock_in -period 10 [get_ports clock_in]

# Incerteza no clock (jitter+skew)
set_clock_uncertainty 0.2 [get_clocks clock_in]

# Atrasos de entrada e saída (ajustar conforme seu ambiente)
set_input_delay 2.0 -clock clock_in [all_inputs]
set_output_delay 2.0 -clock clock_in [all_outputs]

# Carregamento típico nas saídas
set_load 0.05 [all_outputs]

# Slew nas entradas
set_input_transition 0.1 [all_inputs]