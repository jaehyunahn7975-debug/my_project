class ubus_slave_driver extends uvm_driver #(ubus_transfer);
    `uvm_component_utils(ubus_slave_driver)
    
    virtual ubus_if.slv_mp vif;
    ubus_transfer rsp;

    function new(string name, uvm_component parent);
	super.new(name, parent);
    endfunction: new
    
    function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	if (!uvm_config_db#(virtual ubus_if.slv_mp)::get(this,"","vif",vif))
	`uvm_fatal("NOVIF", "No virtual interface specified for this driver instance")
    endfunction
    
    task run_phase(uvm_phase phase);
	rsp = ubus_transfer::type_id::create("rsp");
	forever begin
	    @(posedge vif.ubus_clock iff (vif.ubus_read == 1 || vif.ubus_write == 1));
	    if (vif.ubus_read) begin
		vif.ubus_state	<= 1;
		seq_item_port.get_next_item(rsp);
		drive_read_response(rsp);
		seq_item_port.item_done();
	    end
	    else if (vif.ubus_write) begin
//@(posedge vif.ubus_clock);
		rsp.addr    = vif.ubus_addr;
		rsp.size    = 2**vif.ubus_size;
		drive_write_response(rsp);
		seq_item_port.get_next_item(rsp);
		seq_item_port.item_done();
	    end
	end   
	`uvm_info("SLV_DRV", "RUN Phase Check", UVM_MEDIUM)
    endtask: run_phase
    
    task drive_read_response(ubus_transfer rsp);
	`uvm_info("SLV_DRV", "Processing READ transaction", UVM_MEDIUM)
	`uvm_info("SLV_DRV", $sformatf("\n%s",rsp.sprint()), UVM_MEDIUM)
	for (int i = 0; i < rsp.size; i++) begin
	    repeat(rsp.state[i]) begin
		vif.ubus_state	<= 1;
		@(posedge vif.ubus_clock);
	    end
	    vif.ubus_state  <= 0;
	    if (rsp.error[i]) begin
		vif.ubus_error <= 1'b1;
		@(posedge vif.ubus_clock);
		break;
	    end
	    else begin
	    vif.ubus_data   <= rsp.data[i];
	    vif.ubus_error  <= rsp.error[i];
	    @(posedge vif.ubus_clock);
	    end
	end
	`uvm_info("SLV_DRV", "PUT DATA INTERFACE END", UVM_LOW) 
	vif.ubus_data   <= 'z;
	vif.ubus_error  <= 'z;
    endtask: drive_read_response
    
    task drive_write_response(ubus_transfer rsp);
	`uvm_info("SLV_DRV", "Processing WRITE transaction", UVM_MEDIUM)
	for (int i = 0; i < rsp.size; i++) begin
	    repeat(rsp.state[i]) begin
		vif.ubus_state	<= 1;
		@(posedge vif.ubus_clock);
	    end
	    vif.ubus_state  <= 0;
	    if (rsp.error[i]) begin
		vif.ubus_error <= 1'b1;
		@(posedge vif.ubus_clock);
		break;
	    end
	    else begin
	    vif.ubus_error  <= rsp.error[i];
	    @(posedge vif.ubus_clock);
	    end
	end
	vif.ubus_error  <= 'z;
    endtask: drive_write_response

endclass: ubus_slave_driver


