class ubus_scoreboard extends uvm_scoreboard;
    `uvm_component_utils_begin(ubus_scoreboard)
    `uvm_field_int(num_writes, UVM_DEFAULT|UVM_DEC)
    `uvm_field_int(num_reads, UVM_DEFAULT|UVM_DEC)
    `uvm_component_utils_end
    
    uvm_analysis_imp #(ubus_transfer, ubus_scoreboard) item_collected_export;
    protected int num_writes	= 0;
    protected int num_reads	= 0;
    protected int unsigned m_mem_expected[int unsigned];
    
    function new(string name, uvm_component parent);
	super.new(name,parent);
    endfunction
    
    function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	item_collected_export = new("item_collected_export", this);
    endfunction
    
    function void write(ubus_transfer tr);
	`uvm_info("SB.RECV", $sformatf("Got trans: addr=0x%0h size=%0d r=%0b w=%0b data=%p", tr.addr, tr.size, tr.read, tr.write, tr.data),UVM_LOW)
	if(tr.read) num_reads++;
	if(tr.write) num_writes++;
	memory_verify(tr);
    endfunction
    
    protected function void memory_verify(input ubus_transfer tr);
	for (int i=0; i < tr.size; i++) begin
	    int unsigned addr = tr.addr + i;
	    int unsigned data = tr.data[i];
	    if(tr.read) begin
		if(m_mem_expected.exists(addr)) begin
		  assert(m_mem_expected[addr] == data) else
		  `uvm_error("SCOREBOARD", "Data mismatch!")
		end else begin
		  m_mem_expected[addr] = data ;
		end
	    end
	    if (tr.write) begin
		m_mem_expected[addr] = data;
	    end
	    `uvm_info("SCOREBOARD", "GOOD Action", UVM_LOW)
	end
    endfunction
    
    virtual function void report_phase(uvm_phase phase);
	`uvm_info("SCOREBOARD", $sformatf("Final Report: %0d writes, %0d reads", num_writes, num_reads), UVM_LOW)
    endfunction

endclass
