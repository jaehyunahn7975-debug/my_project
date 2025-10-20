class ubus_item extends uvm_sequence_item;
  rand bit [31:0] addr;
  rand bit [31:0] data;
  rand bit        is_read; // 1=read, 0=write

  `uvm_object_utils_begin(ubus_item)
    `uvm_field_int(addr, UVM_ALL_ON)
    `uvm_field_int(data, UVM_ALL_ON)
    `uvm_field_int(is_read, UVM_ALL_ON)
  `uvm_object_utils_end

  constraint c_default { addr[1:0] == 2'b00; }

  function new(string name="ubus_item");
    super.new(name);
  endfunction
endclass


