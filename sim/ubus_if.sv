interface ubus_if(input bit clk);

  // Simple UBUS-like bus for VIP demo
  logic        reset_n;
  logic [31:0] addr;
  logic [31:0] wdata;
  logic [31:0] rdata;
  logic        read;
  logic        write;
  logic        valid;
  logic        ready;

  // Master drives request; Slave responds
  clocking mst_cb @(posedge clk);
    output addr, wdata, read, write, valid;
    input  rdata, ready;
  endclocking

  clocking slv_cb @(posedge clk);
    input  addr, wdata, read, write, valid;
    output rdata, ready;
  endclocking

  modport master(clocking mst_cb, input clk, output reset_n);
  modport slave(clocking slv_cb, input clk, input reset_n);
  modport mon(input addr, wdata, rdata, read, write, valid, ready, input reset_n, input clk);

endinterface


