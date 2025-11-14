class ubus_coverage extends uvm_subscriber #(ubus_transfer);
    `uvm_component_utils(ubus_coverage)
//cover group assertion 
//ubus_transfer one get and sample


covergroup tr_cg with function sample(ubus_transfer tr);
    rw_cvpt : coverpoint (tr.write){
	bins READ = {0};
	bins WRITE = {1};
}
    addr_cvpt : coverpoint tr.addr {
	bins LOW = {['h00: 'h3F]};
	bins MID_LOW = {['h40: 'h7F]};
	bins MID_HIGH = {['h80 : 'hBF]};
	bins HIGH = {['hC0: 'hFF]};
}
    data_cvpt : coverpoint tr.data[0] iff(tr.size > 0) { 
	option.auto_bin_max = 3;}
    cr_cc : cross addr_cvpt, rw_cvpt;
endgroup : tr_cg

//make
function new(string name, uvm_component parent);
	super.new(name, parent);
	tr_cg = new();
endfunction

virtual function void write(ubus_transfer t);
`uvm_info("COV", $sformatf("Sampling coverage : addr=0x%0h, read=%0b, write=%0b, size=%0d, data=%p", t.addr, t.read, t.write, t.size, t.data), UVM_LOW)

tr_cg.sample(t);
endfunction

endclass : ubus_coverage
