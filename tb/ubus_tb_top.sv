`timescale 1ns/1ps;
module ubus_tb_top;
    // ---------- UVM Package Import     ---------- \\
    import uvm_pkg::*;
    import ubus_agent_pkg::*;
    import ubus_env_pkg::*;
    import ubus_test_pkg::*;
    
    ubus_if vif();
    int num_write_trans;
    int num_read_trans;
    int num_inc_write_trans;
    int num_inc_read_trans;
    initial vif.ubus_clock = 0;
    always #5 vif.ubus_clock = ~vif.ubus_clock;
    
   //---------- Simulation Start Block ---------- \\
    initial begin
	$fsdbDumpfile("test.fsdb");
	$fsdbDumpvars(0,ubus_tb_top);
	if ($value$plusargs("WRITE_COUNT=%d", num_write_trans)) begin
	    `uvm_info("TB_TOP", $sformatf("Plusarg NUM_WRITE_TRANSACTION : %d",num_write_trans), UVM_LOW)
	    uvm_config_db#(int)::set(null, "*", "num_write_trans", num_write_trans);
	end
	if ($value$plusargs("READ_COUNT=%d", num_read_trans)) begin
	    `uvm_info("TB_TOP", $sformatf("Plusarg NUM_INC_READ_TRANSACTION : %d",num_read_trans), UVM_LOW)
	    uvm_config_db#(int)::set(null, "*", "num_read_trans", num_read_trans);
	end
	if ($value$plusargs("INC_WRITE_COUNT=%d", num_inc_write_trans)) begin
	    `uvm_info("TB_TOP", $sformatf("Plusarg NUM_INC_WRITE_TRANSACTION : %d",num_inc_write_trans), UVM_LOW)
	    uvm_config_db#(int)::set(null, "*", "num_inc_write_trans", num_inc_write_trans);
	end
	if ($value$plusargs("INC_READ_COUNT=%d", num_inc_read_trans)) begin
	    `uvm_info("TB_TOP", $sformatf("Plusarg NUM_INC_READ_TRANSACTION : %d",num_inc_read_trans), UVM_LOW)
	    uvm_config_db#(int)::set(null, "*", "num_inc_read_trans", num_inc_read_trans);
	end
	uvm_config_db#(virtual ubus_if)::set(null, "*", "vif", vif);
	run_test();
    end

endmodule

