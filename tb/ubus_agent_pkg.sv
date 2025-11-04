package ubus_agent_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  
  `include "../tb/ubus_transfer.sv"
  `include "../master_vip/ubus_master_sequencer.sv"
  `include "../master_vip/ubus_master_monitor.sv"
  `include "../master_vip/ubus_master_driver.sv"
  `include "../master_vip/ubus_master_sequence.sv"
  `include "../master_vip/ubus_master_write_word_seq.sv"
  `include "../master_vip/ubus_master_read_word_seq.sv"
  `include "../master_vip/ubus_master_agent.sv"
  `include "../slave_vip/ubus_slave_sequencer.sv"
  `include "../slave_vip/ubus_slave_monitor.sv"
  `include "../slave_vip/ubus_slave_driver.sv"
  `include "../slave_vip/ubus_slave_sequence.sv"
  `include "../slave_vip/ubus_slave_agent.sv"

endpackage


