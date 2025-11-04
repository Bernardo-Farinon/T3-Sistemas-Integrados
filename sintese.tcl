# Prof. Marlon Moraes
# marlon.moraes@pucrs.br

# projeto_genus/
# ├── source/          # VHDLs
# ├── reports/         # relatórios
# ├── netlist/         # saída
# ├── sintese.tcl      # script principal
# └── constraints.sdc  # restrições

# =========================================================
# Script de síntese - Cadence Genus
# =========================================================

# Caminhos para bibliotecas
set_db library /soft64/design-kits/stm/65nm-cmos065/CORE65GPSVT/5.2/libs/CORE65GPSVT_nom_1.00V_25C.lib

# Arquivos de design RTL
read_hdl -vhdl {source/ps2_driver_pkg.vhd}
read_hdl -vhdl {source/ps2_driver.vhd}

# Elabora RTL
elaborate ps2_driver

# Carrega constraints
read_sdc constraints.sdc

# Síntese genérica
syn_gen

# Síntese mapeada para célula da biblioteca
syn_map

# Relatórios básicos
report_timing > reports/timing.rpt
report_area   > reports/area.rpt
report_power  > reports/power.rpt

# Exporta netlist sintetizado
write_hdl > netlist/ps2_driver_mapped.v

# Exporta banco de dados para rodadas futuras
write_db ps2_driver.db
# se quiser ler o arquivo.
# read_db ps2_driver.db

exit
