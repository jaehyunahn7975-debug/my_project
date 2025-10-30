class ubus_master_driver extends uvm_driver #(ubus_transfer);

	//---UVM FACTORY --//
	
`uvm_component_utils(ubus_master_driver)

//--create envirionment--/

virtual ubus_if vif;

//----constructor---//
function new(string name, uvm_component parent);
	super.new(name, parent);
endfunction

function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	if(!uvm_config_db#(virtual ubus_if)::get(this, "", "vif", vif)) begin
		`uvm_fatal("NOVIF", "No virtual interface specified for this driver instance") end
	endfunction

//---simulation execution --//
task run_phase(uvm_phase phase);
	ubus_transfer tr;
	forever begin
		seq_item_port.get_next_item(tr);
		drive_transfer(tr);
		seq_item_port.item_done();
	end
endtask

task drive_transfer(ubus_transfer tr);
	@(posedge vif.ubus_clock);
	vif.ubus_addr <= tr.addr;
	vif.ubus_write <= tr.write;
	vif.ubus_read <= tr.read;
	vif.ubus_data <= tr.data[0];
endtask

endclass


