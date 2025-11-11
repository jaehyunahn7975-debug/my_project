class ubus_slave_monitor extends uvm_monitor;
    //---UVM Factory---//
    `uvm_component_utils(ubus_slave_monitor)
    
    //---create environment--//
    virtual ubus_if vif;
    ubus_transfer   req;
    
    //UVM_analysis_port//
    uvm_analysis_port #(ubus_transfer)	item_collected_port;
    uvm_analysis_port #(ubus_transfer)	request_aport;
    
    //variable Declaration//
    typedef enum {IDLE, ADDR_PHASE, DATA_PHASE, COMPLETE} monitor_state_e;
    monitor_state_e current_state = IDLE;
    int data_beat_count = 0;
    
    //--constructor --//
    function new(string name, uvm_component parent);
	super.new(name, parent);
	item_collected_port	= new("item_collected_port", this);
	request_aport		= new("request_aport", this);
    endfunction
    //component creation & configuration//
    function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	req = ubus_transfer::type_id::create("req");
	if (!uvm_config_db#(virtual ubus_if)::get(this,"","vif", vif))
	`uvm_fatal("NOVIF", "virtual interface not set for monitor");
    endfunction
    
//------simulation execution ---//
    task run_phase(uvm_phase phase);
	forever begin
	    @(posedge vif.ubus_clock);
	    if (vif.ubus_read || vif.ubus_write) begin
	    req.addr    = vif.ubus_addr;
	    req.size    = 2**vif.ubus_size;
	    req.read    = vif.ubus_read;
	    req.write   = vif.ubus_write;
	    req.data    = new[req.size];
	    request_aport.write(req);
//	    if (req.read) begin
//	      collect_delayed_read_data(req);
//	    end else if (req.write) begin
//	      collect_write_data_immediately(req);
//	    end
	    `uvm_info("SLV_MON", $sformatf("publishing trans addr=0x%0h size=%0d r=%0b w=%0b", req.addr, req.size, req.read, req.write), UVM_LOW)
	    item_collected_port.write(req);
	    `uvm_info("SLV_MON", $sformatf("Monitored request addr=%h size=%d", req.addr, req.size), UVM_LOW)
	    end
	end
	`uvm_info("SLV_MON", "Run Phase Check", UVM_MEDIUM)
    endtask

endclass
