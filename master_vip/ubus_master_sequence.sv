class ubus_master_sequence extends uvm_sequence #(ubus_transfer);


//---	UVM FACTORY ---//

`uvm_object_utils(ubus_master_sequence)

//--	constructor --//
function new(string name = "ubus_master_sequence");
	super.new(name);
endfunction

//--simulation execution --//
task body();
	ubus_transfer tr;
	repeat(10)begin
		tr = ubus_transfer::type_id::create("tr");
		assert(tr.randomize());
		start_item(tr);
		finish_item(tr);
	end
	`uvm_info("SEQ", $sformatf("Randomized tr: %s", tr.sprint()), UVM_MEDIUM)
endtask

endclass
