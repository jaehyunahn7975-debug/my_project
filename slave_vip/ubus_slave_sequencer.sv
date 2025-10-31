class ubus_slave_sequencer extends uvm_sequencer #(ubus_transfer);
  `uvm_component_utils(ubus_slave_sequencer)
  uvm_tlm_fifo #(ubus_transfer) request_fifo;

  function new(string name="ubus_slave_sequencer", uvm_component parent=null);
    super.new(name, parent);
    request_fifo = new("request_fifo", this);
  endfunction: new


endclass: ubus_slave_sequencer
