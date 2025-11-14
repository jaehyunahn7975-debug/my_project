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
	ubus_transfer tr;
	tr = ubus_transfer::type_id::create("slv_mon_tr");
	forever begin
	    @(posedge vif.ubus_clock);
	    if (vif.ubus_read || vif.ubus_write) begin
	    tr.addr    = vif.ubus_addr;
	    tr.size    = 2**vif.ubus_size;
	    tr.read    = vif.ubus_read;
	    tr.write   = vif.ubus_write;
	    tr.data    = new[tr.size];
	    //write: master drive data, slave is same timing sample
	    if(tr.write) begin
		foreach(tr.data[i]) begin
		    @(posedge vif.ubus_clock);
		    tr.data[i] = vif.ubus_data;
		end
	    end
//	    if (tr.read) begin
//		    //read : slave drive response
//		foreach(tr.data[i]) begin
//	//   wait(vif.ubus_state == 0);
//		    @(posedge vif.ubus_clock);
//		    tr.data[i] = vif.ubus_data;
//		end
//	    end
	    `uvm_info("SLV_MON", $sformatf("publishing trans addr=0x%0h size=%0d r=%0b w=%0b data=%p", tr.addr, tr.size, tr.read, tr.write, tr.data), UVM_LOW)
	    request_aport.write(tr);
	    item_collected_port.write(tr);
	    end
	end
	`uvm_info("SLV_MON", "Run Phase Check", UVM_MEDIUM)
    endtask

endclass
