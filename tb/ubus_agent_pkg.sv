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
    `include "../tb/ubus_base_sequence.sv"
    `include "../tb/incr_read_byte_seq.sv"
    `include "../tb/incr_write_byte_seq.sv"
    `include "../tb/incr_read_write_read_seq.sv"
    `include "../tb/read_modify_write_seq.sv"
    `include "../tb/boundary_seq.sv"
    `include "../tb/ubus_virtual_sequencer.sv"
    `include "../tb/ubus_virtual_sequence.sv"
 
endpackage


