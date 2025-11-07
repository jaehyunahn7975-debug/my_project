class ubus_slave_sequencer extends uvm_sequencer #(ubus_transfer);
    `uvm_component_utils(ubus_slave_sequencer)
    uvm_tlm_analysis_fifo #(ubus_transfer) request_fifo;
    
    function new(string name="ubus_slave_sequencer", uvm_component parent=null);
	super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	request_fifo = new("request_fifo", this);
    endfunction: build_phase

endclass: ubus_slave_sequencer
