
SIM  = $(shell cd hdl; find sim -name '*.sv' | sed 's|\.sv||')
WAVE = $(shell cd hdl; find sim -name '*.sv' | sed 's|\.sv|.wave|')
HDL  = $(shell find hdl -type f)

build: $(HDL)
	xvlog --sv $(HDL)

.PHONY: $(SIM)
$(SIM): build
	$(eval SIM_ID = $(shell echo '$@' | sed 's|/|_|'))
	xelab --debug typical --top $(SIM_ID) --snapshot $(SIM_ID)
	xsim -t xsim_cfg.tcl $(SIM_ID) --wdb xsim.dir/$(SIM_ID)/$(SIM_ID).wdb
	rm -f xsim*.jou xsim*.log xsim*.pb xelab*.log xelab*.pb xvlog*.log xvlog*.pb

.PHONY: $(WAVE)
$(WAVE): build
	$(eval SIM_ID = $(shell echo '$@' | sed 's|/|_|'))
	$(MAKE) $(shell echo '$@' | sed 's|.wave||')
	gtkwave xsim.dir/$(SIM_ID)/$(SIM_ID).wdb

.PHONY: clean
clean:
	rm -rf xsim.dir
