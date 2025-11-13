class ubus_virtual_sequencer extends uvm_sequencer;
    `uvm_component_utils(ubus_virtual_sequencer)

    ubus_master_sequencer   master_sequencer;
    ubus_slave_sequencer    slave_sequencer;
    //Constructor
    function new(string name="ubus_virtual_sequencer", uvm_component parent=null);
	super.new(name, parent);
    endfunction
 
endclass
