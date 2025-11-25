class ubus_master_driver extends uvm_driver #(ubus_transfer);

    //---UVM FACTORY --//
    `uvm_component_utils(ubus_master_driver)

    //--create envirionment--/
    virtual ubus_if.mst_mp	vif;

    //----constructor---//
    function new(string name, uvm_component parent);
	super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	if(!uvm_config_db#(virtual ubus_if.mst_mp)::get(this, "", "vif", vif)) begin
	    `uvm_fatal("NOVIF", "No virtual interface specified for this driver instance")
	end
    endfunction

    //---simulation execution --//
    task run_phase(uvm_phase phase);
	ubus_transfer	req;
	ubus_transfer	rsp;
	req = ubus_transfer::type_id::create("mst_drv_req");
	rsp = ubus_transfer::type_id::create("mst_drv_rsp");
	forever begin
	    seq_item_port.get_next_item(req);
	    drive_transfer(req);
	    `uvm_info("MST_DRV", "DRIVER DRIVE TASK Check", UVM_MEDIUM)
	    `uvm_info("MST_DRV", $sformatf("\n%s",req.sprint()), UVM_MEDIUM)
	    rsp.copy(req);
	    rsp.set_id_info(req);
	    seq_item_port.item_done(rsp);
	end
	`uvm_info("MST_DRV", "Run Phase Check", UVM_MEDIUM)
    endtask

    task drive_transfer(ubus_transfer tr);
	//address phase//
	@(posedge vif.ubus_clock);
	vif.ubus_addr	<= tr.addr;
	vif.ubus_size	<= (tr.size == 1) ? 2'b00
			 : (tr.size == 2) ? 2'b01
			 : (tr.size == 4) ? 2'b10
			 : (tr.size == 8) ? 2'b11
			 : 2'b00;
	vif.ubus_write	<= tr.write;
	vif.ubus_read	<= tr.read;
	`uvm_info("MST_DRV", "DRIVER DRIVE REQUEST", UVM_MEDIUM)
	//data phase//
	if (tr.write) begin
	    for(int i = 0; i < tr.size; i++) begin
		@(posedge vif.ubus_clock iff vif.ubus_state == 0);
		vif.ubus_write	<= 0;
		vif.ubus_read	<= 0;
		vif.ubus_addr	<= 'z;
		vif.ubus_size	<= 'z;
		vif.ubus_data	<= tr.data[i];
		vif.ubus_bip	<= (i == tr.size-1)? 0 : 1;
		`uvm_info("MST_DRV", "DRIVER DRIVE WRITE DATA", UVM_MEDIUM)
	    end
	end else if (tr.read) begin
	    if (tr.data.size() != tr.size) tr.data = new[tr.size];
	    for ( int i = 0; i < tr.size; i++) begin
		@(posedge vif.ubus_clock iff vif.ubus_state == 0);
		vif.ubus_write	<= 0;
		vif.ubus_read	<= 0;
		vif.ubus_addr	<= 'z;
		vif.ubus_size	<= 'z;
		vif.ubus_bip    <= (i == tr.size-1) ? 0 : 1;
  		#1step;
		tr.data[i]	= vif.ubus_data;
		`uvm_info("MST_DRV", "DRIVER GET READ DATA", UVM_MEDIUM)
	    end
	end
	//deassert //
	@(posedge vif.ubus_clock iff vif.ubus_state == 0);
	vif.ubus_data	<= 'z;
    endtask
endclass


