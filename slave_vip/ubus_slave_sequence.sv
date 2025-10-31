class ubus_slave_sequence extends uvm_sequence #(ubus_transfer);
  `uvm_object_utils(ubus_slave_sequence)
  `uvm_declare_p_sequencer(ubus_slave_sequencer)
  ubus_transfer req;
  ubus_transfer rsp;

  function new(string name="ubus_slave_sequence");
    super.new(name);
    req = ubus_transfer::type_id::create("req");
    rsp = ubus_transfer::type_id::create("rsp");
  endfunction

  task body();
    forever begin
    p_sequencer.request_fifo.get(req);
    `uvm_info("Request Queue", "GOT item from FIFO",UVM_LOW)
    req.print();
    start_item(req);
    finish_item(req);
    end
  endtask
endclass:ubus_slave_sequence
