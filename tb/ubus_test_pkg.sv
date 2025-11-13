package ubus_test_pkg;
  import uvm_pkg::*;
  import ubus_agent_pkg::*;
  import ubus_env_pkg::*;
  `include "../master_vip/ubus_master_test.sv"
  `include "../slave_vip/ubus_slave_test.sv"
  `include "../tb/ubus_write_test.sv"
  `include "../tb/ubus_read_test.sv"
  `include "../tb/ubus_virtual_sequence_test.sv"

endpackage
