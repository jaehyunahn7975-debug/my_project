class scoreboard;
    transaction scb_trx;
    transaction tr_array[$] = {};
    transaction temp_tr;
    int err_cnt = 0;
    int wr_cnt;
   
    mailbox #(transaction) scb_mbox;
    event gen_done, scb_done, cov_done; 
    task run();
	$display("[SCB] run() is started...");
	wr_cnt = 0;
	wait (gen_done.triggered);
	forever begin
	    scb_trx = new();
	    scb_trx.print("SCB");
	    scb_mbox.get(scb_trx);
	    if (scb_trx.is_write) begin
	        tr_array.push_back(scb_trx);
		wr_cnt++;
	    end else begin
	        if (!scb_trx.pslverr) begin
		    temp_tr = tr_array.pop_front();
		    if (temp_tr.data == scb_trx.data)
		        $display("[SCB] wr/rd transfer of addr %h with data %h checked", scb_trx.addr, scb_trx.data);
		    else begin
		        $display("[SCB] wr/rd transfer of addr %h mismatch data %h checked\n\ pwdata : %h", scb_trx.addr, temp_tr.data, scb_trx.data);
		        err_cnt++;
		    end
		end else begin
		    $display("[SCB] wr/rd transfer of addr %h slverr occurred %h checked\n\ pwdata : %h", scb_trx.addr, temp_tr.data, scb_trx.data);
		    err_cnt++;
		end
	    end
	    if ((tr_array.size() == 0) && (wr_cnt !=0) && (!scb_mbox.try_peek(scb_trx))) break ;
	end
	wait	(cov_done.triggered)    ;
	check();
    endtask

    function void check();
	if (err_cnt == 0)
	    $display("[SCB] Simulation PASS");
	else
	    $display("[SCB] Simulation FAIL, err_cnt : %d", err_cnt);
	-> scb_done;
    endfunction
endclass
