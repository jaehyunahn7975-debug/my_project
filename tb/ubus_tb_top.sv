`timescale 1ns/1ps;
module ubus_tb_top;
    // ---------- UVM Package Import     ---------- \\
    import uvm_pkg::*;
    import ubus_agent_pkg::*;
    import ubus_env_pkg::*;
    import ubus_test_pkg::*;
    
    ubus_if vif();
    
    initial vif.ubus_clock = 0;
    always #5 vif.ubus_clock = ~vif.ubus_clock;
    
     ---------- Simulation Start Block ---------- \\
    initial begin
	$fsdbDumpfile("test.fsdb");
	$fsdbDumpvars(0,ubus_tb_top);
	uvm_config_db#(virtual ubus_if)::set(null, "*", "vif", vif);
	run_test();
    end

endmodule

