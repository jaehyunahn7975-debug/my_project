class ubus_slave_monitor extends uvm_monitor;
    //---UVM Factory---//
    `uvm_component_utils(ubus_slave_monitor)
    
    //---create environment--//
    virtual ubus_if.slv_mp  vif;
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
	if (!uvm_config_db#(virtual ubus_if.slv_mp)::get(this,"","vif", vif))
	`uvm_fatal("NOVIF", "virtual interface not set for monitor");
    endfunction
    
//------simulation execution ---//
    task run_phase(uvm_phase phase);
	ubus_transfer tr;
	tr = ubus_transfer::type_id::create("slv_mon_tr");
	forever begin
	    @(vif.monitor_cb iff vif.monitor_cb.ubus_read || vif.monitor_cb.ubus_write);
	    tr.addr    = vif.monitor_cb.ubus_addr;
	    tr.size    = 2**vif.monitor_cb.ubus_size;
	    tr.read    = vif.monitor_cb.ubus_read;
	    tr.write   = vif.monitor_cb.ubus_write;
	    tr.data    = new[tr.size];
	    tr.error   = new[tr.size];
	    //write: master drive data, slave is same timing sample
	    if(tr.write) begin
		foreach(tr.data[i]) begin
		    @(vif.monitor_cb iff vif.monitor_cb.ubus_state == 0);
		    if (vif.monitor_cb.ubus_error) begin
			tr.error[i] = vif.monitor_cb.ubus_error;
			break;
		    end
		    else
			tr.error[i] = vif.monitor_cb.ubus_error;

		    tr.data[i] = vif.monitor_cb.ubus_data;
		    tr.error[i] = vif.monitor_cb.ubus_error;
	        end
	        request_aport.write(tr);
	        @(vif.monitor_cb);
	        item_collected_port.write(tr);
	    end
	    else if (tr.read) begin
	//    	@(vif.monitor_cb);
	        request_aport.write(tr);
	    end
	    `uvm_info("SLV_MON", $sformatf("Publishing trans addr=0x%0h size=%0d r=%0b w=%0b data=%p", tr.addr, tr.size, tr.read, tr.write, tr.data), UVM_LOW)
	end
	`uvm_info("SLV_MON", "Run Phase Check", UVM_MEDIUM)
    endtask

endclass
