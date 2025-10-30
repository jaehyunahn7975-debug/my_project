module ubus_tb_top;
// ---------- UVM Package Import     ---------- \\
  import uvm_pkg::*;
  ubus_if vif();

  initial vif.ubus_clock = 0;
  always #5 vif.ubus_clock = ~vif.ubus_clock;

  ubus_if vif();

  initial begin
    vif.ubus_clock = 0;
  uvm_config_db#(virtual ubus_if)::set(null, "*", "vif", vif);
  end
  always #5 vif.ubus_clock = ~vif.ubus_clock;

// ---------- Simulation Start Block ---------- \\
  initial begin
	  uvm_config_db#(virtual ubus_if)::set(null, "*", "vif", vif);
	  run_test();
  end
endmodule

