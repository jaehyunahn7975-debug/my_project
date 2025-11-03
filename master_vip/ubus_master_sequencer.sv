class ubus_master_sequencer extends uvm_sequencer #(ubus_transfer);

//----	UVM FACTORY	----//
`uvm_component_utils(ubus_master_sequencer)

//---	constructor	--//
function new(string name = "ubus_master_sequencer", uvm_component parent = null);
	super.new(name);
endfunction

endclass
