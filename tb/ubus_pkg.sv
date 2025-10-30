package ubus_pkg;
  import uvm_pkg::*;
  `include "../tb/ubus_transfer.sv"

  `include "../slave_vip/ubus_driver.sv"
  `include "../slave_vip/ubus_monitor.sv"
  `include "../slave_vip/ubus_sequencer.sv"
  `include "../slave_vip/ubus_slave_sequence.sv"
  `include "../slave_vip/ubus_slave_agent.sv"

  `include "../tb/ubus_env.sv"
  `include "../tb/ubus_test.sv"


endpackage


