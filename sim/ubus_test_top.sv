module ubus_test_top;
  bit clk;
  ubus_if ubus(clk);

  // Simple slave model: always ready, returns rdata=addr^32'hA5A5A5A5
  initial begin
    ubus.reset_n = 1'b1;
    ubus.slv_cb.ready <= 1'b1;
    forever begin
      @(posedge clk);
      if (ubus.valid && ubus.read) begin
        ubus.slv_cb.rdata <= ubus.addr ^ 32'hA5A5A5A5;
      end
    end
  end

  initial begin
    forever #5 clk = ~clk;
  end
endmodule


