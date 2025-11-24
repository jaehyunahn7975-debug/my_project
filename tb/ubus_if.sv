interface ubus_if #(parameter ADDR_WIDTH = 16, DATA_WIDTH = 8)
    (input ubus_clock, input ubus_reset);
    wire [ADDR_WIDTH-1:0] ubus_addr;
    wire [1:0] ubus_size;
    wire ubus_read;
    wire ubus_write;
    wire ubus_bip;
    wire [DATA_WIDTH-1:0] ubus_data;
    wire ubus_state;
    wire ubus_error;
    
    clocking monitor_cb @(posedge ubus_clock);
	default input #1step;
	input	ubus_addr,  ubus_size,	ubus_read,  ubus_write,	ubus_bip;
	input	ubus_data;
	input	ubus_state, ubus_error;
    endclocking
    
    modport mst_mp (
	clocking    monitor_cb,
	input	ubus_clock, ubus_reset,
	output	ubus_addr,  ubus_size,	ubus_read,  ubus_write,	ubus_bip,
	inout	ubus_data,
	input	ubus_state, ubus_error
    );
    
    modport slv_mp (
	clocking    monitor_cb,
	input	ubus_clock, ubus_reset,
	input	ubus_addr,  ubus_size,	ubus_read,  ubus_write,	ubus_bip,
	inout	ubus_data,
	output	ubus_state, ubus_error
    );
    
endinterface
