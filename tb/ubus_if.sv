interface ubus_if #(parameter ADDR_WIDTH = 16, DATA_WIDTH = 8);
    logic ubus_clock;
    logic ubus_reset;
    logic [ADDR_WIDTH-1:0] ubus_addr;
    logic [1:0] ubus_size;
    logic ubus_read;
    logic ubus_write;
    logic ubus_bip;
    logic [DATA_WIDTH-1:0] ubus_data;
    logic ubus_state;
    logic ubus_error;
    
    clocking cb @(posedge ubus_clock);
	default input #1step output #1step;
	output ubus_addr, ubus_size, ubus_read, ubus_write, ubus_bip, ubus_data;
	input  ubus_state, ubus_error;
    endclocking
    
    modport drv_mp (
	input  ubus_clock, ubus_reset,
	output ubus_addr, ubus_size, ubus_read, ubus_write, ubus_bip, ubus_data,
	input  ubus_state, ubus_error
    );
    
    modport mon_mp (
	input ubus_clock, ubus_reset,
	input ubus_addr, ubus_size, ubus_read, ubus_write, ubus_bip, ubus_data,
	input ubus_state, ubus_error
    );
    
endinterface
