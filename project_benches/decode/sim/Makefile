
export NUM_TXNS ?= 50
export UVM_VERBOSITY ?= UVM_MEDIUM

RTL_DIR = ../rtl
TB_DIR = ../tb
TEST_PKG_DIR = $(TB_DIR)/tests/decode_test_pkg
VIP_IN_PKG_DIR = ../../../verification_ip/interface_packages/decode_in_if_pkg
VIP_OUT_PKG_DIR = ../../../verification_ip/interface_packages/decode_out_if_pkg
ENV_PKG_DIR = ../../../verification_ip/environment_package/decode_env_pkg
PREDICTION_PKG_DIR = ../../../verification_ip/interface_packages/lc3_prediction_pkg

# RTL files
RTL_SOURCES = $(RTL_DIR)/data_defs.v \
              $(RTL_DIR)/Decode_Pipelined.v

# All files for qrun (in compilation order)
QRUN_SOURCES = ../../../verification_ip/src/decode_in_if.sv \
               ../../../verification_ip/src/decode_out_if.sv \
               $(VIP_IN_PKG_DIR)/decode_in_if_pkg.sv \
               $(VIP_OUT_PKG_DIR)/decode_out_if_pkg.sv \
               $(PREDICTION_PKG_DIR)/lc3_prediction_pkg.sv \
               $(ENV_PKG_DIR)/decode_env_pkg.sv \
               ../../../verification_ip/src/decode_in_driver_bfm.svh \
               ../../../verification_ip/src/decode_in_monitor_bfm.svh \
               ../../../verification_ip/src/decode_out_monitor_bfm.svh \
               $(TEST_PKG_DIR)/decode_test_pkg.sv \
               $(TB_DIR)/testbench/hdl_top.sv \
               $(TB_DIR)/testbench/hvl_top.sv \
               $(RTL_SOURCES)

# Include directories
INCDIRS = +incdir+$(VIP_IN_PKG_DIR) \
          +incdir+$(VIP_OUT_PKG_DIR) \
          +incdir+$(PREDICTION_PKG_DIR) \
          +incdir+$(ENV_PKG_DIR) \
          +incdir+$(TB_DIR)/testbench \
          +incdir+$(TEST_PKG_DIR)

# UVM arguments
UVM_ARGS = +UVM_TESTNAME=test_top +num_txns=$(NUM_TXNS) +UVM_VERBOSITY=$(UVM_VERBOSITY)

# Phony targets
.PHONY: all clean compile run debug wave.do

# Main run target with qrun and Visualizer
run: clean modelsim.ini wave.do
	qrun -64 \
		$(INCDIRS) \
		$(QRUN_SOURCES) \
		-uvm \
		-timescale 1ns/1ps \
		-top hdl_top \
		-top hvl_top \
		-gui \
		-visualizer \
		-onfinish stop \
		-classdebug \
		-uvmcontrol=all \
		-msgmode both \
		-modelsimini modelsim.ini \
		-l run.log \
		-do "set IterationLimit 140000; set NoQuitOnFinish 1; run 0; do wave.do; run -all" \
		$(UVM_ARGS) \
		-debug,livesim \
		-qwavedb=+signal+memory=1024+report+parameter+class+assertion+uvm_schematic+msg+classmemory=1024+statictaskfunc

# Debug targets
p1_debug: run

# Simpler debug run for Project 2 using a minimal qrun invocation
p2_debug: clean modelsim.ini
	qrun -64 \
		$(INCDIRS) \
		$(QRUN_SOURCES) \
		-uvm \
		-timescale 1ns/1ps \
		-top hdl_top \
		-top hvl_top \
		-modelsimini modelsim.ini \
		-uvmcontrol=all \
		-msgmode both \
		-l run.log \
		$(UVM_ARGS)

# Waveform configuration
wave.do:
	@echo "add wave -divider \"Top Level\"" > wave.do
	@echo "add wave -position insertpoint sim:/hdl_top/*" >> wave.do
	@echo "add wave -divider \"UVM Test\"" >> wave.do
	@echo "add wave -position insertpoint sim:/hvl_top/*" >> wave.do
	@echo "add wave -divider \"Decode Module\"" >> wave.do
	@echo "add wave -position insertpoint sim:/hdl_top/dut/*" >> wave.do
#	@echo "add wave -divider \"LC3 Decode Interface\"" >> wave.do
#	@echo "add wave -position insertpoint sim:/hdl_top/decode_if/*" >> wave.do

clean:
	rm -f certe_dump.xml
	rm -f design.bin
	rm -rf qrun.out
	rm -rf .visualizer
	rm -f qwave.db
	rm -f run.log
	rm -rf work
	rm -f transcript *.wlf
	rm -f modelsim.ini
	rm -f wave.do
	rm -f qwave.db.lock
	rm -f visualizer.ses

# Generate a local, writable modelsim.ini so tool doesn't try to modify global ini
modelsim.ini:
	vmap -c
