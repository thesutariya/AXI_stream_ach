
#seed_num=--seed


# ============================================================
# Include directories for all folders
# ============================================================
INC = +incdir+../ENV \
      +incdir+../ENV/Master \
      +incdir+../ENV/MAC \
      +incdir+../TEST \
      +incdir+../TOP \
      +incdir+../rtl

# ============================================================
# Top module name
# ============================================================
module = "axi_str_top"

# ============================================================
# Package / File Paths (Compile Order)
# ============================================================
MASTERPKG = ../ENV/Master/axi_master_pkg.sv
#SLAVEPKG  = ../ENV/Slave/axi_str_slave_pkg.sv
MACPKG    = ../ENV/MAC/mac_pkg.sv
ENVPACKAGE = ../ENV/axi_str_env_pkg.sv
TESTPKG   = ../TEST/axi_str_pkg.sv
TOP       = ../TOP/axi_str_top.sv

# ============================================================
# Compile Order: Master -> Slave -> MAC -> Env -> Test -> Top
# ============================================================
comp:
	vlog $(MASTERPKG) $(MACPKG) $(ENVPACKAGE) $(TESTPKG) $(TOP) $(INC)

# ============================================================
# Run Simulation
# ============================================================
sim:
	vsim -voptargs=+acc $(module) -c -do "run -all; exit"

