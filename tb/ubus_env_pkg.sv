package ubus_env_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  import ubus_agent_pkg::*;
  `uvm_analysis_imp_decl(_exp)
  `uvm_analysis_imp_decl(_act)
  `include "../tb/ubus_scoreboard.sv"
  `include "../tb/ubus_coverage.sv"
  `include "../master_vip/ubus_master_env.sv"
  `include "../slave_vip/ubus_slave_env.sv"
  `include "../tb/ubus_env.sv"

endpackage
