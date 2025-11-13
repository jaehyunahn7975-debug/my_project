class ubus_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(ubus_scoreboard)
//Two Input Chaneel = exp, act//
    uvm_analysis_imp_exp #(ubus_transfer, ubus_scoreboard) exp_imp;
    uvm_analysis_imp_act #(ubus_transfer, ubus_scoreboard) act_imp;
//save exp data in memory//
    protected int num_writes	= 0;
    protected int num_reads	= 0;
    protected int unsigned mem_expected[int unsigned];
    
    function new(string name, uvm_component parent);
	super.new(name,parent);
    endfunction
    
    function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	exp_imp = new("exp_imp", this);
	act_imp = new("act_imp", this);
    endfunction
// doing transaction from master(exp)
    function void write_exp(ubus_transfer tr);
	`uvm_info("SB.EXP", $sformatf("EXP : addr=0x%0h size=%0d r=%0b w=%0b data=%p", tr.addr, tr.size, tr.read, tr.write, tr.data),UVM_LOW)
	if(tr.write) begin
	    foreach(tr.data[i])
		mem_expected[tr.addr+i] = tr.data[i];
	    num_writes++;
	end
    endfunction
    //do transaction from slave(act)
    function void write_act(ubus_transfer tr);
	`uvm_info("SB.ACT", $sformatf("ACT : addr=0x%0h size=%0d r=%0b w=%0b data=%p", tr.addr, tr.size, tr.read, tr.write, tr.data),UVM_LOW)
//Act read data vs mem_expected 
	if(tr.read) begin
	    foreach(tr.data[i]) begin
		int unsigned a = tr.addr + i;
		if(mem_expected.exists(a)) begin
		    assert(mem_expected[a] == tr.data[i]) 
		    else `uvm_error("SCOREBOARD",$sformatf("READ mismatch @0x%0h exp=%0h act=%0h", a, mem_expected[a], tr.data[i]));
		end 
		else begin
		//no exp : warning or reset
		`uvm_warning("SCOREBOARD", $sformatf("No EXP for READ @0x%0h; adopting ACT as EXP", a))
		mem_expected[a] = tr.data[i] ;
		end
	    end
	    num_reads++;
	end
//act(real) write vs exp write
	if (tr.write) begin
	    foreach (tr.data[i]) begin
		int unsigned a = tr.addr + i;
		if(mem_expected.exists(a)) begin
		    assert(mem_expected[a] == tr.data[i]) 
		    else `uvm_error("SCOREBOARD",$sformatf("WRITE mismatch @0x%0h exp=%0h act=%0h", a, mem_expected[a], tr.data[i]));
		end 
		else begin
		//no exp : warning or reset
		`uvm_warning("SCOREBOARD", $sformatf("No EXP for WRITE @0x%0h; adopting ACT as EXP", a))
		mem_expected[a] = tr.data[i] ;
		end
	    end
    end
    endfunction
    
    function void report_phase(uvm_phase phase);
	`uvm_info("SCOREBOARD", $sformatf("Final Report: %0d writes, %0d reads", num_writes, num_reads), UVM_LOW)
    endfunction

endclass
