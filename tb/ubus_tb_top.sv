`timescale 1ns/1ps;
module ubus_tb_top;
    // ---------- UVM Package Import     ---------- \\
    import uvm_pkg::*;
    import ubus_agent_pkg::*;
    import ubus_env_pkg::*;
    import ubus_test_pkg::*;
    
    ubus_if vif();
    int num_transactions = 10;
    initial vif.ubus_clock = 0;
    always #5 vif.ubus_clock = ~vif.ubus_clock;
    
   //---------- Simulation Start Block ---------- \\
    initial begin
	$fsdbDumpfile("test.fsdb");
	$fsdbDumpvars(0,ubus_tb_top);
	$value$plusargs("COUNT=%d", num_transactions);
	$display("[TB_TOP] Plusarg COUNT = %d", num_transactions);
	uvm_config_db#(virtual ubus_if)::set(null, "*", "vif", vif);
	uvm_config_db#(int)::set(null, "*", "num_transactions", num_transactions);
	run_test();
    end

endmodule

