class ubus_slave_driver extends uvm_driver #(ubus_transfer);
  `uvm_component_utils(ubus_slave_driver)

  virtual ubus_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction: new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual ubus_if)::get(this,"","vif",vif))
    `uvm_fatal("NOVIF", "No virtual interface specified for this driver instance")
  endfunction


  task run_phase(uvm_phase phase);
    forever begin
      ubus_transfer rsp;
      seq_item_port.get_next_item(rsp);
      if (rsp.read) begin
	drive_transfer(rsp);
      end
      else if (rsp.write) begin
	drive_write_response(rsp);
      end
      seq_item_port.item_done(rsp);
    end   
  endtask: run_phase

  task drive_transfer(ubus_transfer tr);
    @(posedge vif.ubus_clock);
    vif.ubus_addr   <= tr.addr;
    vif.ubus_write  <= tr.write;
    vif.ubus_read   <= tr.read;
    vif.ubus_data   <= tr.data[0];
  endtask: drive_transfer

  virtual protected task drive_read_response(ubus_transfer rsp);
    `uvm_info("SLV_DRV", "Processing READ transaction", UVM_LOW)
  for (int i = 0; i < rsp.size; i++) begin
    vif.ubus_state  <= 0;
    vif.ubus_data   <= rsp.data[i];
    vif.ubus_bip    <= (i == rsp.size-1) ? 0 : 1;
    @(posedge vif.ubus_clock);
  end

  vif.ubus_data <= 'z;
  vif.ubus_bip	<= 'z;
  endtask: drive_read_response

  virtual protected task drive_write_response(ubus_transfer rsp);
    `uvm_info("SLV_DRV", "Processing WRITE transaction", UVM_LOW)
    vif.ubus_state  <= 0;
    vif.ubus_error  <= rsp.error;
    @(posedge vif.ubus_clock);

    vif.ubus_error  <= 'z;
  endtask: drive_write_response



endclass: ubus_slave_driver


