verdiSetActWin -dock widgetDock_<Message>
simSetSimulator "-vcssv" -exec "simv" -args
debImport "-dbdir" "simv.daidir/"
debLoadSimResult /DATA/home/edu013/UVM_TB/missions/mission_1/sim/verilog_sim.fsdb
wvCreateWindow
verdiWindowResize -win $_Verdi_1 "0" "0" "892" "566"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
srcDeselectAll -win $_nTrace1
srcSelect -signal "pclk" -line 7 -pos 1 -win $_nTrace1
srcAddSelectedToWave -clipboard -win $_nTrace1
wvDrop -win $_nWave2
verdiSetActWin -win $_nWave2
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 0)}
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_verilog"
wvSetPosition -win $_nWave2 {("G1" 16)}
wvSetPosition -win $_nWave2 {("G1" 16)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_verilog/addr_list\[15:0\]} \
{/tb_verilog/data_list\[15:0\]} \
{/tb_verilog/err_cnt\[31:0\]} \
{/tb_verilog/num\[31:0\]} \
{/tb_verilog/paddr\[7:0\]} \
{/tb_verilog/pclk} \
{/tb_verilog/penable} \
{/tb_verilog/prdata\[31:0\]} \
{/tb_verilog/pready} \
{/tb_verilog/presetn} \
{/tb_verilog/pselx} \
{/tb_verilog/pslverr} \
{/tb_verilog/pwdata\[31:0\]} \
{/tb_verilog/pwrite} \
{/tb_verilog/repeat_val\[31:0\]} \
{/tb_verilog/temp_data\[31:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 )} \
           
wvSetPosition -win $_nWave2 {("G1" 16)}
wvSetPosition -win $_nWave2 {("G1" 16)}
wvSetPosition -win $_nWave2 {("G1" 16)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_verilog/addr_list\[15:0\]} \
{/tb_verilog/data_list\[15:0\]} \
{/tb_verilog/err_cnt\[31:0\]} \
{/tb_verilog/num\[31:0\]} \
{/tb_verilog/paddr\[7:0\]} \
{/tb_verilog/pclk} \
{/tb_verilog/penable} \
{/tb_verilog/prdata\[31:0\]} \
{/tb_verilog/pready} \
{/tb_verilog/presetn} \
{/tb_verilog/pselx} \
{/tb_verilog/pslverr} \
{/tb_verilog/pwdata\[31:0\]} \
{/tb_verilog/pwrite} \
{/tb_verilog/repeat_val\[31:0\]} \
{/tb_verilog/temp_data\[31:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 )} \
           
wvSetPosition -win $_nWave2 {("G1" 16)}
wvGetSignalClose -win $_nWave2
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 0
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvSetCursor -win $_nWave2 126282.089431 -snap {("G1" 3)}
wvSelectGroup -win $_nWave2 {G1}
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
srcDeselectAll -win $_nTrace1
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiFindBar -show -widget MTB_SOURCE_TAB_1
verdiFindBar -pattern "addr_list" -next -widget MTB_SOURCE_TAB_1
srcAction -pos 107 4 9 -win $_nTrace1 -name "addr_list\[i\]" -ctrlKey off
srcAction -pos 107 4 9 -win $_nTrace1 -name "addr_list\[i\]" -ctrlKey off
verdiFindBar -pattern "addr_list" -next -widget MTB_SOURCE_TAB_1
verdiFindBar -pattern "addr_list" -next -widget MTB_SOURCE_TAB_1
verdiFindBar -pattern "addr_list" -next -widget MTB_SOURCE_TAB_1
verdiFindBar -pattern "addr_list" -next -widget MTB_SOURCE_TAB_1
verdiFindBar -pattern "addr_list" -next -widget MTB_SOURCE_TAB_1
verdiFindBar -pattern "addr_list" -next -widget MTB_SOURCE_TAB_1
srcDeselectAll -win $_nTrace1
srcSelect -word -line 104 -pos 1 -win $_nTrace1
srcAction -pos 104 1 5 -win $_nTrace1 -name "prepare_data" -ctrlKey off
srcAction -pos 53 3 0 -win $_nTrace1 -name "prepare_data" -ctrlKey off
srcAction -pos 104 1 0 -win $_nTrace1 -name "prepare_data" -ctrlKey off
srcAction -pos 53 3 0 -win $_nTrace1 -name "prepare_data" -ctrlKey off
srcAction -pos 104 1 0 -win $_nTrace1 -name "prepare_data" -ctrlKey off
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
verdiSetActWin -win $_nWave2
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollDown -win $_nWave2 1
srcDeselectAll -win $_nTrace1
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiFindBar -show -widget MTB_SOURCE_TAB_1
verdiFindBar -pattern "temp_data" -next -widget MTB_SOURCE_TAB_1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
verdiSetActWin -win $_nWave2
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
debExit
