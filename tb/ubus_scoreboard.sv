class ubus_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(ubus_scoreboard)
//Two Input Chaneel = exp, act//
    uvm_analysis_imp_exp #(ubus_transfer, ubus_scoreboard) exp_imp;
    uvm_analysis_imp_act #(ubus_transfer, ubus_scoreboard) act_imp;

//save exp data in memory//
    protected int num_writes	= 0;
    protected int num_reads	= 0;
    protected int unsigned m_mem[int unsigned];
    ubus_slave_sequence slv_seq;

    function new(string name, uvm_component parent);
	super.new(name,parent);
    endfunction
    
    function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	exp_imp = new("exp_imp", this);
	act_imp = new("act_imp", this);
	if(!uvm_config_db#(ubus_slave_sequence)::get(this, "", "slv_seq_handle", slv_seq))
	    `uvm_fatal("noseq", "failed to get slave_sequence handle")
	
    endfunction
// doing transaction from master(exp)
//  function void write_exp(ubus_transfer tr);
//      `uvm_info("SB.EXP", $sformatf("EXP : addr=0x%0h size=%0d r=%0b w=%0b data=%p", tr.addr, tr.size, tr.read, tr.write, tr.data),UVM_LOW)
//      if(tr.write) begin
//          foreach(tr.data[i])
//      	m_mem[tr.addr+i] = tr.data[i];
//          num_writes++;
//      end
//  endfunction
    //do transaction from slave(act)
    function void write_exp(ubus_transfer tr);
	`uvm_info("SB.EXP", $sformatf("EXP : addr=0x%0h size=%0d r=%0b w=%0b data=%p", tr.addr, tr.size, tr.read, tr.write, tr.data),UVM_LOW)
//Act read data 
	if(tr.read) begin
	    foreach(tr.data[i]) begin
		int unsigned a = tr.addr + i;
		if(tr.error[i]) begin
			`uvm_error("SCOREBOARD_ERROR", $sformatf("Error Signal detected Addr:%0h data=%0h", tr.addr+i, tr.data[i]));  
			break;
		end
		if(slv_seq.m_mem.exists(a)) begin
		    assert(slv_seq.m_mem[a] == tr.data[i]) begin
			`uvm_info("SCOREBOARD_MATCH", $sformatf("READ OK @0x%0h exp=%0h = act=%0h", a, slv_seq.m_mem[a], tr.data[i]), UVM_LOW);  
		    end
		    else `uvm_error("SCOREBOARD_MISMATCH",$sformatf("READ mismatch @0x%0h exp=%0h act=%0h", a, slv_seq.m_mem[a], tr.data[i]));
		end 
		else 
		    `uvm_warning("SCOREBOARD_WARNING", $sformatf("No data in slabve memory @0x%0h", a))
	    end
	    num_reads++;
	end
    endfunction
//act(real) write vs exp write
    function void write_act(ubus_transfer tr);
	`uvm_info("SB.ACT", $sformatf("ACT : addr=0x%0h size=%0d r=%0b w=%0b data=%p", tr.addr, tr.size, tr.read, tr.write, tr.data),UVM_LOW)
	if (tr.write) begin
	    foreach (tr.data[i]) begin
		int unsigned a = tr.addr + i;
		if(tr.error[i]) begin
			`uvm_error("SCOREBOARD_ERROR", $sformatf("Error Signal detected Addr:%0h data=%0h", tr.addr+i, tr.data[i]));  
			break;
		end
		if(slv_seq.m_mem.exists(a)) begin
			assert(slv_seq.m_mem[a] == tr.data[i]) begin
		    `uvm_info("SCOREBOARD_MATCH", $sformatf("WRITE OK @0x%0h exp=%0h = act=%0h", a, slv_seq.m_mem[a], tr.data[i]), UVM_LOW); 
		    end 
		    else `uvm_error("SCOREBOARD_MISMATCH",$sformatf("WRITE mismatch @0x%0h exp=%0h act=%0h", a, slv_seq.m_mem[a], tr.data[i]));
		end 
		else begin
		//no exp : warning or reset
		    `uvm_warning("SCOREBOARD_WARNING", $sformatf("No EXP for WRITE @0x%0h; adopting ACT as EXP", a))
//    slv_seq.m_mem[a] = tr.data[i] ;
   `uvm_info("SCB_DEBUG", $sformatf("I am looking at Sequence ID [%0d]. Mem is empty.", slv_seq.get_inst_id()), UVM_NONE)
		end
	    end
	    num_writes++;
	end
    endfunction
    
    function void report_phase(uvm_phase phase);
	`uvm_info("SCOREBOARD", $sformatf("Final Report: %0d writes, %0d reads", num_writes, num_reads), UVM_LOW)
    endfunction

endclass
