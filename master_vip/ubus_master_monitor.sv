class ubus_master_monitor extends uvm_monitor;
    //---- UVM Factory 	---//
    `uvm_component_utils(ubus_master_monitor)

    //---	create envirionment	--//
    virtual ubus_if.mst_mp vif;
    ubus_transfer req;

    ///UVM_analysis port///
    uvm_analysis_port #(ubus_transfer) item_collected_port;

    //////variable Declaration//
    typedef enum {IDLE, ADDR_PHASE, DATA_PHASE, COMPLETE} monitor_state_e;
    monitor_state_e current_state = IDLE;
    int data_beat_count = 0;

    //---	constructor 	--//
    function new(string name, uvm_component parent);
	super.new(name, parent);
	item_collected_port = new("item_collected_port", this);
    endfunction

    //Component Creation & Configuration//
    function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	if (!uvm_config_db#(virtual ubus_if.mst_mp)::get(this, "", "vif", vif)) begin
	    `uvm_fatal("NOVIF", "No virtual interface specified for this monitor instance") 
	end
    endfunction

    //---	simulation execution 	---//
    task run_phase(uvm_phase phase);
	forever begin
	    @(posedge vif.ubus_clock);
	    if (vif.ubus_read || vif.ubus_write) begin
		ubus_transfer req = ubus_transfer::type_id::create("req");
		req.addr = vif.ubus_addr;
		case (vif.ubus_size)
		    2'b00 : req.size = 1;
		    2'b01 : req.size = 2;
		    2'b10 : req.size = 4;
		    2'b11 : req.size = 8;
		endcase
		req.read    = vif.ubus_read;
		req.write   = vif.ubus_write;
		req.data    = new[req.size];
		
		//timing control//
		if (req.write) begin
		//write = posedge sample//
		    for(int i = 0; i < req.size; i++ ) begin
			@(posedge vif.ubus_clock);
			req.data[i] = vif.ubus_data;
		    end
		end
		if (req.read) begin
		//read state==0 wait//
		    for (int i = 0; i< req.size; i++) begin
//			wait (vif.ubus_state == 0);
			@(posedge vif.ubus_clock);
			req.data[i] = vif.ubus_data;
		    end
		    item_collected_port.write(req);
		end
		`uvm_info("MST_MON", $sformatf("Publishing trans addr=0x%0h size=%0d r=%0b w=%b", req.addr, req.size, req.read, req.write), UVM_LOW)
	    end
	end
	`uvm_info("MST_MON", "Run Phase Check", UVM_MEDIUM)
    endtask
endclass
