class monitor;
    transaction mon_trx;

    virtual apb_interface vif;
    function new(virtual apb_interface apb_if);
	this.vif = apb_if;
    endfunction

    task run();
	$display("[MON] run() is started...");
	mon_trx=new();
	@(vif.cb);
	$display("vif.pready:%b",vif.pready);
	$display("vif.pselx:%b",vif.pselx);
	$display("vif.penable:%b",vif.penable);
	wait (vif.pready && vif.pselx && vif.penable);

	mon_trx.addr = vif.paddr;
	mon_trx.is_write = vif.pwrite ? 1:0;
	mon_trx.data = vif.pwrite ? vif.pwdata : vif.prdata;
	mon_trx.pslverr = vif.pslverr;
	mon_trx.print("MON");
	@(negedge vif.pready);
    endtask

endclass
