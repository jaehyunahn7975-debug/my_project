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
	vif.ubus_size <= (tr.size == 1) ? 2'b00: (tr.size == 2) ? 2'b01 : (tr.size == 4) ? 2'b10 : (tr.size == 8) ? 2'b11 : 2'b00;
	@(posedge vif.ubus_clock);
       vif.ubus_size <= 'z;
vif.ubus_addr <= 'z;
vif.ubus_write <= 0;
vif.ubus_read <= 0;
if (tr.write) begin
	for(int i = 0; i< tr.size; i++) begin
		vif.ubus_data <= tr.data[i];
		@(posedge vif.ubus_clock);
	end
end else if (tr.read) begin
	for ( int i = 0; i < tr.size; i++) begin
		@(posedge vif.ubus_clock);
		tr.data[i] = vif.ubus_data;
	end
end
endtask

endclass


