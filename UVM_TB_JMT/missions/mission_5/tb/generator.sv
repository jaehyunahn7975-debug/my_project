class generator;
    parameter	RW_REGION 	= 8	;
    logic  [RW_REGION -1 : 0]  apb_addr_list[$];
    transaction rd_trx, gen_trx ;
    mailbox #(transaction) tr_mbox;
    mailbox #(transaction) rd_mbox;

    event gen_done;
    int num, repeat_val;
 
    task run();
	$display("[GEN] run() is started...");
	if ($value$plusargs("num=%d", num))
	    repeat_val = num;
	else
	    repeat_val = 16;
	wr_gen();
	rd_gen();
	-> gen_done;
    endtask

    task wr_gen();
	for(int i=0; i < repeat_val; i++) begin
	    gen_trx = new();
	    if (!gen_trx.randomize() 
	    	with {
	    		is_write == 1;
	    		addr inside {['h00: 'hFF]};
	    		})
	    $display("[GEN] ERROR, randomization failed");
	    gen_trx.print("GEN");
	    tr_mbox.put(gen_trx);
	    apb_addr_list.push_back(gen_trx.addr);
	end
    endtask

    task rd_gen();
	foreach (apb_addr_list[i]) begin
	    gen_trx = new();
	    rd_trx = new();
	    if (!gen_trx.randomize() 
	    	with {
	    		is_write == 0;
	    		addr == apb_addr_list[i];
	    		})
	    $display("[GEN] ERROR, randomization failed");
	    tr_mbox.put(gen_trx);
	    gen_trx.print("GEN");
	    rd_mbox.get(rd_trx);
	    $display("[GEN] wr/rd transfer of addr %h generation is done...",rd_trx.addr);
	end
    endtask

endclass
