`timescale 1ns/1ps;
module dummy_dut (
    ubus_if.slv_mp  mst_if,
    ubus_if.mst_mp  slv_if
    );
    assign slv_if.ubus_addr	= mst_if.ubus_addr;
    assign slv_if.ubus_size	= mst_if.ubus_size;
    assign slv_if.ubus_read	= mst_if.ubus_read;
    assign slv_if.ubus_write	= mst_if.ubus_write;
    assign slv_if.ubus_bip	= mst_if.ubus_bip;
    alias slv_if.ubus_data	= mst_if.ubus_data;
    assign mst_if.ubus_state	= slv_if.ubus_state;
    assign mst_if.ubus_error	= slv_if.ubus_error;

endmodule

module ubus_tb_top;
    // ---------- UVM Package Import     ---------- \\
    import uvm_pkg::*;
    import ubus_agent_pkg::*;
    import ubus_env_pkg::*;
    import ubus_test_pkg::*;
   
    logic   clk; 
    logic   rst; 
    ubus_if m_vif(clk, rst);
    ubus_if s_vif(clk, rst);
   
   dummy_dut u_dut (
    .mst_if (m_vif.slv_mp), 
    .slv_if (s_vif.mst_mp)
    );
     
    int num_write_trans;
    int num_read_trans;
    int num_inc_write_trans;
    int num_inc_read_trans;
    int no_wait;
    initial clk = 0;
    initial rst = 0;
    always #5 clk = ~clk;
    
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
	if ($value$plusargs("NO_WAIT=%d", no_wait)) begin
	    `uvm_info("TB_TOP", $sformatf("Plusarg NO_WAIT : %d",no_wait), UVM_LOW)
	    uvm_config_db#(int)::set(null, "*", "no_wait", no_wait);
	end

	uvm_config_db#(virtual ubus_if.mst_mp)::set(null, "*.master_agent*", "vif", m_vif);
	uvm_config_db#(virtual ubus_if.slv_mp)::set(null, "*.slave_agent*", "vif", s_vif);
	run_test();
    end

endmodule

