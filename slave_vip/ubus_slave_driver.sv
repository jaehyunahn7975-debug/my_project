class ubus_slave_driver extends uvm_driver #(ubus_transfer);
  `uvm_component_utils(ubus_slave_driver)

  virtual ubus_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
  endfunction: new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual ubus_if)::get(this,"","vif",vif))
    `uvm_fatal("NOVIF", "No virtual interface specified for this driver instance")
  endfunction


  task run_phase(uvm_phase phase);
    ubus_transfer tr;
    forever begin
      `uvm_info("Driver", "before_get_next_item",UVM_LOW)
      seq_item_port.get_next_item(tr);
      `uvm_info("Driver", "get_next_item",UVM_LOW)
      drive_transfer(tr);
      seq_item_port.item_done(tr);
    end   
    
  endtask: run_phase

  task drive_transfer(ubus_transfer tr);
    @(posedge vif.ubus_clock);
    vif.ubus_addr   <= tr.addr;
    vif.ubus_write  <= tr.write;
    vif.ubus_read   <= tr.read;
    vif.ubus_data   <= tr.data[0];
  endtask: drive_transfer

endclass: ubus_slave_driver


