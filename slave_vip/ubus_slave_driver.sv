class ubus_slave_driver extends uvm_driver #(ubus_transfer);
    `uvm_component_utils(ubus_slave_driver)
    
    virtual ubus_if vif;
    ubus_transfer rsp;

    function new(string name, uvm_component parent);
	super.new(name, parent);
    endfunction: new
    
    function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	if (!uvm_config_db#(virtual ubus_if)::get(this,"","vif",vif))
	`uvm_fatal("NOVIF", "No virtual interface specified for this driver instance")
    endfunction
    
    task run_phase(uvm_phase phase);
	forever begin
	    seq_item_port.get_next_item(rsp);
	    if (rsp.read)   drive_read_response(rsp);
	    else if (rsp.write) drive_write_response(rsp);
	    seq_item_port.item_done();
	end   
	`uvm_info("SLV_DRV", "RUN Phase Check", UVM_MEDIUM)
    endtask: run_phase
    
    task drive_read_response(ubus_transfer rsp);
	`uvm_info("SLV_DRV", "Processing READ transaction", UVM_MEDIUM)
	rsp.print();
	for (int i = 0; i < rsp.size; i++) begin
	    vif.ubus_state  <= 0;
	    vif.ubus_data   <= rsp.data[i];
	    vif.ubus_error  <= rsp.error;
	    `uvm_info("SLV_DRV", "PUT DATA INTERFACE", UVM_MEDIUM)
	    @(posedge vif.ubus_clock);
	    vif.ubus_error  <= 'z;
	end
//	`uvm_info("SLV_DRV", "PUT DATA INTERFACE END", UVM_LOW) 
//	vif.ubus_data   <= 'z;
//	vif.ubus_bip    <= 'z;
    endtask: drive_read_response
    
    task drive_write_response(ubus_transfer rsp);
	`uvm_info("SLV_DRV", "Processing WRITE transaction", UVM_MEDIUM)
	for (int i = 0; i < rsp.size; i++) begin
	    vif.ubus_state  <= 0;
	    vif.ubus_error  <= rsp.error;
	    @(posedge vif.ubus_clock);
	    vif.ubus_error  <= 'z;
	end
    endtask: drive_write_response

endclass: ubus_slave_driver


