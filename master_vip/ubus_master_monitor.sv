class ubus_master_monitor extends uvm_monitor;

//---- UVM Factory 	---//

`uvm_component_utils(ubus_master_monitor)

//---	create envirionment	--//
virtual ubus_if vif;

//---	constructor 	--//

function new(string name, uvm_component parent);
	super.new(name, parent);
endfunction

function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	if (!uvm_config_db#(virtual ubus_if)::get(this, "", "vif", vif)) begin
		`uvm_fatal("NOVIF", "No virtual interface specified for this monitor instance") end
	endfunction

//---	simulatino execution 	---//
task run_phase(uvm_phase phase);
	forever begin
		@(posedge vif.ubus_clock); end
	endtask


endclass
