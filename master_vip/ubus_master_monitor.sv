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
	req = ubus_transfer::type_id::create("req");
    endfunction

    //---	simulation execution 	---//
    task run_phase(uvm_phase phase);
	forever begin
	    @(vif.monitor_cb iff (vif.monitor_cb.ubus_read || vif.monitor_cb.ubus_write));
	    req.addr = vif.monitor_cb.ubus_addr;
	    case (vif.monitor_cb.ubus_size)
	        2'b00 : req.size = 1;
	        2'b01 : req.size = 2;
	        2'b10 : req.size = 4;
	        2'b11 : req.size = 8;
	    endcase
	    req.read    = vif.monitor_cb.ubus_read;
	    req.write   = vif.monitor_cb.ubus_write;
	    req.data    = new[req.size];
	    req.error   = new[req.size];
	    
	    //timing control//
	    if (req.write) begin
	    //write = posedge sample//
	        for(int i = 0; i < req.size; i++ ) begin
//	    	@(posedge vif.monitor_cb.ubus_clock);
		   @(vif.monitor_cb iff vif.monitor_cb.ubus_state == 0);
		   req.data[i] = vif.monitor_cb.ubus_data;
	        end
	    end
	    if (req.read) begin
	    //read state==0 wait//
	        for (int i = 0; i< req.size; i++) begin
//	    	wait (vif.monitor_cb.ubus_state == 0);
	    	//@(posedge vif.monitor_cb.ubus_clock);
		    @(vif.monitor_cb iff vif.monitor_cb.ubus_state == 0);
		    if (vif.monitor_cb.ubus_error) begin
			req.error[i] = vif.monitor_cb.ubus_error;
			break;
		    end
		    else
			req.error[i] = vif.monitor_cb.ubus_error;
		   req.data[i] = vif.monitor_cb.ubus_data;
	        end
		`uvm_info("MST_MON", $sformatf("\n%s",req.sprint()), UVM_MEDIUM)
	        item_collected_port.write(req);
	    end
	    `uvm_info("MST_MON", $sformatf("Publishing trans addr=0x%0h size=%0d r=%0b w=%b", req.addr, req.size, req.read, req.write), UVM_LOW)
	end
	`uvm_info("MST_MON", "Run Phase Check", UVM_MEDIUM)
    endtask
endclass
