class ubus_transfer extends uvm_sequence_item;

    // ----------     Key Fields        ---------- \\
    rand bit		[15:0]  addr;
    rand int unsigned		size;
    rand bit	     		read; 
    rand bit	     		write; 
    rand bit		[ 7:0]  data    [];
    rand int unsigned		state   [];
    rand bit			error	[]; 

// ----------    Constructor       ---------- \\
    function new(string name="ubus_transfer");
	super.new(name);
    endfunction

// ----------	    Constraint	   ---------- \\
    constraint cst_size		{ size	    inside	{1,2,4,8}   ;}
    constraint cst_rdwr		{ {write,read}    !=		2'b11	    ;}
    constraint cst_data		{ data.size()	    ==		size	    ;}
    constraint cst_state	{ state.size()    inside	size	    ;}
    constraint cst_state_time	{ foreach   (state[i]) 
				{ state[i]  dist
				{ 0 :/ 50, [1:2] :/ 30, [3:5] :/ 10, [6:8] :/ 7, [9:10] :/ 3};}}

// ----------  UVM Macro Registration ---------- \\
    `uvm_object_utils_begin(ubus_transfer)
	`uvm_field_int(addr	, UVM_DEFAULT)
	`uvm_field_int(size	, UVM_DEFAULT)
	`uvm_field_int(read	, UVM_DEFAULT)
	`uvm_field_int(write    , UVM_DEFAULT)
	`uvm_field_array_int(error    , UVM_DEFAULT)
	`uvm_field_array_int(data   , UVM_DEFAULT)
	`uvm_field_array_int(state  , UVM_DEFAULT)
    `uvm_object_utils_end

endclass


