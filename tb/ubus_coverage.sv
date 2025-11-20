class ubus_coverage extends uvm_subscriber #(ubus_transfer);
    `uvm_component_utils(ubus_coverage)

    //transaction coverage
    covergroup cov_trans with function sample(ubus_transfer tr);
	option.per_instance = 1;
	trans_addr : coverpoint tr.addr {
	    option.auto_bin_max = 16;
	}

	trans_dir : coverpoint tr.read;

	trans_size : coverpoint tr.size {
	    bins sizes[] = {1, 2, 4, 8};
	    illegal_bins other = default;
	}

	trans_addrXdir : cross trans_addr, trans_dir;
	trans_dirXsize : cross trans_dir, trans_size;
    endgroup : cov_trans

    covergroup cov_trans_beat with function sample(bit [15:0] addr, bit rd, bit unsigned [7:0] data);
	option.per_instance = 1;
	beat_addr : coverpoint addr { 
	    option.auto_bin_max = 16;
	}
	beat_dir : coverpoint rd;
	beat_data : coverpoint data {
	    option.auto_bin_max = 8;
	}
	beat_addrXdir : cross beat_addr, beat_dir;
	beat_addrXdata : cross beat_addr, beat_data;
    endgroup : cov_trans_beat


    //make
    function new(string name, uvm_component parent);
	super.new(name, parent);
	cov_trans = new();
	cov_trans_beat = new();
    endfunction

    virtual function void write(ubus_transfer t);
	real cov_coverage;
	cov_trans.sample(t);
	cov_coverage = $get_coverage();
	`uvm_info("COV", $sformatf("Sampling coverage : addr=0x%0h, read=%0b, write=%0b, size=%0d, data=%p, Coverage = %f%%", t.addr, t.read, t.write, t.size, t.data, cov_coverage), UVM_LOW)

	if (t.size > 0) begin
	    foreach (t.data[i]) begin
		cov_trans_beat.sample(t.addr + i, t.read, t.data[i]);
	    end
	end
    endfunction

    function void report_phase(uvm_phase phase);
	real current_cov;
	real current_beat_cov;
	super.report_phase(phase);
    
	current_cov	    = cov_trans.get_inst_coverage(); 
	current_beat_cov    = cov_trans_beat.get_inst_coverage(); 
    
	`uvm_info("COV_REPORT", $sformatf("Final Coverage Result: %0.2f%%", current_cov), UVM_NONE)
	`uvm_info("COV_REPORT", $sformatf("Final BEAT Coverage Result: %0.2f%%", current_beat_cov), UVM_NONE)
    endfunction

endclass : ubus_coverage
