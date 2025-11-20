simSetSimulator "-vcssv" -exec "simv" -args -uvmDebug on
debImport "-sverilog" "-ntb_opts" "uvm-1.2" "../../rtl/router.sv" \
          "../../rtl/router_io.sv" "../../rtl/ral/host_io.sv" \
          "../../rtl/reset_io.sv" "../../rtl/router_test_top.sv" \
          "./packages/router_stimulus_pkg.sv" "./packages/router_env_pkg.sv" \
          "./packages/router_test_pkg.sv" "./test.sv" "-l" "simv.log" \
          "+UVM_TESTNAME=test_base" "+UVM_VERBOSITY=UVM_MEDIUM" "+" "+" \
          "+UVM_TR_RECORD" "+UVM_LOG_RECORD" "+ntb_random_seed=1"
debLoadSimResult \
           ./novas.fsdb
wvCreateWindow
srcHBSelect "router_test_top.reset_if" -win $_nTrace1
wvAddSubGroup -win $_nWave2 -holdpost {reset_if(reset_io)}
wvSetPosition -win $_nWave2 {("G1" 0)}
wvSetPosition -win $_nWave2 {("G1/reset_if(reset_io)" 0)}
wvAddSignal -win $_nWave2 "/router_test_top/reset_if/clk" \
           "/router_test_top/reset_if/reset_n"
wvSetPosition -win $_nWave2 {("G1/reset_if(reset_io)" 0)}
wvSetPosition -win $_nWave2 {("G1/reset_if(reset_io)" 2)}
wvSetPosition -win $_nWave2 {("G1/reset_if(reset_io)" 2)}
wvSetPosition -win $_nWave2 {("G1" 0)}
srcHBSelect "router_test_top.router_if" -win $_nTrace1
wvSetPosition -win $_nWave2 {("G1/reset_if(reset_io)" 0)}
wvSetPosition -win $_nWave2 {("G1/reset_if(reset_io)" 1)}
wvSetPosition -win $_nWave2 {("G1/reset_if(reset_io)" 2)}
wvSetPosition -win $_nWave2 {("G2" 0)}
wvAddSubGroup -win $_nWave2 -holdpost {router_if(router_io)}
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G2/router_if(router_io)" 0)}
wvAddSignal -win $_nWave2 "/router_test_top/router_if/clk" \
           "/router_test_top/router_if/frame_n\[15:0\]" \
           "/router_test_top/router_if/valid_n\[15:0\]" \
           "/router_test_top/router_if/din\[15:0\]" \
           "/router_test_top/router_if/dout\[15:0\]" \
           "/router_test_top/router_if/busy_n\[15:0\]" \
           "/router_test_top/router_if/valido_n\[15:0\]" \
           "/router_test_top/router_if/frameo_n\[15:0\]"
wvSetPosition -win $_nWave2 {("G2/router_if(router_io)" 0)}
wvSetPosition -win $_nWave2 {("G2/router_if(router_io)" 8)}
wvSetPosition -win $_nWave2 {("G2/router_if(router_io)" 8)}
wvSetPosition -win $_nWave2 {("G2" 0)}
verdiWindowResize -win Verdi_1 "213" "221" "983" "693"
verdiWindowResize -win Verdi_1 "213" "221" "983" "832"
wvSelectSignal -win $_nWave2 {( "G2/router_if(router_io)" 8 )} 
wvSelectSignal -win $_nWave2 {( "G2/router_if(router_io)" 8 )} 
wvSetPosition -win $_nWave2 {("G2/router_if(router_io)" 8)}
wvExpandBus -win $_nWave2 {("G2/router_if(router_io)" 8)}
wvZoomAll -win $_nWave2
wvScrollUp -win $_nWave2 17
wvScrollDown -win $_nWave2 7
wvScrollUp -win $_nWave2 7
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvSelectSignal -win $_nWave2 {( "G2/router_if(router_io)" 4 )} 
wvSelectSignal -win $_nWave2 {( "G2/router_if(router_io)" 5 )} 
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G2/router_if(router_io)" 4 )} 
wvSetPosition -win $_nWave2 {("G2/router_if(router_io)" 4)}
wvExpandBus -win $_nWave2
wvSetPosition -win $_nWave2 {("G2/router_if(router_io)" 40)}
wvScrollDown -win $_nWave2 3
wvSelectSignal -win $_nWave2 {( "G2/router_if(router_io)" 21 )} 
wvSetPosition -win $_nWave2 {("G2/router_if(router_io)" 21)}
wvExpandBus -win $_nWave2
wvSetPosition -win $_nWave2 {("G2/router_if(router_io)" 56)}
wvZoomAll -win $_nWave2
wvSetCursor -win $_nWave2 127371.656787 -snap {("router_if(router_io)" 31)}
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 9
verdiDockWidgetMaximize -dock windowDock_nWave_2
wvScrollUp -win $_nWave2 9
wvSetCursor -win $_nWave2 94084.463545 -snap {("router_if(router_io)" 18)}
wvSelectSignal -win $_nWave2 {( "G2/router_if(router_io)" 21 )} 
wvSetCursor -win $_nWave2 22008.061648 -snap {("router_if(router_io)" 4)}
wvSetCursor -win $_nWave2 26959.875519 -snap {("router_if(router_io)" 4)}
wvSetCursor -win $_nWave2 24483.968583
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G2/router_if(router_io)" 4 )} 
wvSetPosition -win $_nWave2 {("G2/router_if(router_io)" 4)}
wvCollapseBus -win $_nWave2
wvSetPosition -win $_nWave2 {("G2/router_if(router_io)" 4)}
wvSetPosition -win $_nWave2 {("G2/router_if(router_io)" 40)}
wvSelectSignal -win $_nWave2 {( "G2/router_if(router_io)" 5 )} 
wvSetPosition -win $_nWave2 {("G2/router_if(router_io)" 5)}
wvCollapseBus -win $_nWave2
wvSetPosition -win $_nWave2 {("G2/router_if(router_io)" 5)}
wvSetPosition -win $_nWave2 {("G2/router_if(router_io)" 24)}
verdiDockWidgetRestore -dock windowDock_nWave_2
verdiWindowWorkMode -win $_Verdi_1 -transactionDebug
pabHierTree -win $_pabWnd3 -selectHier "\$trans_root/uvm_test_top"
pabHierTreeExpandItem -win $_pabWnd3 -selectHier "\$trans_root/uvm_test_top"
verdiSetActWin -win $_tProtocolAnalyzer_3
pabHierTree -win $_pabWnd3 -selectHier "\$trans_root/uvm_test_top/env"
pabHierTreeExpandItem -win $_pabWnd3 -selectHier "\$trans_root/uvm_test_top/env"
pabHierTree -win $_pabWnd3 -selectHier "\$trans_root/uvm_test_top/env/i_agt"
pabHierTreeExpandItem -win $_pabWnd3 -selectHier \
           "\$trans_root/uvm_test_top/env/i_agt"
pabHierTree -win $_pabWnd3 -selectStream \
           "\$trans_root/uvm_test_top/env/i_agt/sqr"
pabHierTreeDoubleClick -win $_pabWnd3
pabHierTree -win $_pabWnd3 -selectStream \
           "\$trans_root/uvm_test_top/env/i_agt/drv"
pabHierTree -win $_pabWnd3 -selectHier "\$trans_root/uvm_test_top/env/r_agt"
pabHierTree -win $_pabWnd3 -selectStream \
           "\$trans_root/uvm_test_top/env/i_agt/sqr"
pabCursorSelection -win $_pabWnd3 -cursorTime 20125.519632
pabSelectObject -win $_pabWnd3 -objId 31 -columnIndexes 0
pabDetailsTableCheckRow -win $_pabWnd3 -name "sa"
pabDetailsTableSelectItem -win $_pabWnd3 -name "PreDefined Attributes"
pabDetailsTableCheckRow -win $_pabWnd3 -name "da"
pabDetailsTableSelectItem -win $_pabWnd3 -name "PreDefined Attributes"
pabDetailsTableCheckRow -win $_pabWnd3 -name "payload"
pabDetailsTableSelectItem -win $_pabWnd3 -name "PreDefined Attributes"
pabViewAllTime -win $_pabWnd3
wvCreateWindow
wvSetPosition -win $_nWave6 {("G1" 0)}
wvOpenFile -win $_nWave6 \
           {/DATA/home/edu013/UVM_TB/uvm_tb/missions/solutions/lab3/novas.fsdb}
wvGetSignalOpen -win $_nWave6
wvGetSignalSetScope -win $_nWave6 "/_vcs_msglog"
wvGetSignalSetScope -win $_nWave6 "/router_test_top"
wvGetSignalSetScope -win $_nWave6 "/test"
wvGetSignalSetScope -win $_nWave6 "/router_test_top"
wvGetSignalSetScope -win $_nWave6 "/router_test_top/router_if"
wvSetPosition -win $_nWave6 {("G1" 3)}
wvSetPosition -win $_nWave6 {("G1" 3)}
wvAddSignal -win $_nWave6 -clear
wvAddSignal -win $_nWave6 -group {"G1" \
{/router_test_top/router_if/clk} \
{/router_test_top/router_if/din\[15:0\]} \
{/router_test_top/router_if/dout\[15:0\]} \
}
wvAddSignal -win $_nWave6 -group {"G2" \
}
wvSelectSignal -win $_nWave6 {( "G1" 1 2 3 )} 
wvSetPosition -win $_nWave6 {("G1" 3)}
wvSetPosition -win $_nWave6 {("G1" 3)}
wvSetPosition -win $_nWave6 {("G1" 3)}
wvAddSignal -win $_nWave6 -clear
wvAddSignal -win $_nWave6 -group {"G1" \
{/router_test_top/router_if/clk} \
{/router_test_top/router_if/din\[15:0\]} \
{/router_test_top/router_if/dout\[15:0\]} \
}
wvAddSignal -win $_nWave6 -group {"G2" \
}
wvSelectSignal -win $_nWave6 {( "G1" 1 2 3 )} 
wvSetPosition -win $_nWave6 {("G1" 3)}
wvGetSignalClose -win $_nWave6
wvZoomIn -win $_nWave6
wvZoomIn -win $_nWave6
wvSetCursor -win $_nWave6 823.462466 -snap {("G2" 0)}
wvSetCursor -win $_nWave6 1509.681187 -snap {("G1" 1)}
wvSetCursor -win $_nWave6 1499.123976
wvScrollDown -win $_nWave6 0
wvZoomOut -win $_nWave6
wvGetSignalOpen -win $_nWave6
wvGetSignalSetScope -win $_nWave6 "/_vcs_msglog"
wvGetSignalSetScope -win $_nWave6 "/router_test_top"
wvGetSignalSetScope -win $_nWave6 "/router_test_top/router_if"
wvGetSignalSetScope -win $_nWave6 "/router_test_top/router_if/oMonClk"
wvGetSignalSetScope -win $_nWave6 "/router_test_top/router_if"
wvGetSignalSetScope -win $_nWave6 "/router_test_top/reset_if"
wvSetPosition -win $_nWave6 {("G1" 4)}
wvSetPosition -win $_nWave6 {("G1" 4)}
wvAddSignal -win $_nWave6 -clear
wvAddSignal -win $_nWave6 -group {"G1" \
{/router_test_top/router_if/clk} \
{/router_test_top/router_if/din\[15:0\]} \
{/router_test_top/router_if/dout\[15:0\]} \
{/router_test_top/reset_if/reset_n} \
}
wvAddSignal -win $_nWave6 -group {"G2" \
}
wvSelectSignal -win $_nWave6 {( "G1" 4 )} 
wvSetPosition -win $_nWave6 {("G1" 4)}
wvSetPosition -win $_nWave6 {("G1" 4)}
wvSetPosition -win $_nWave6 {("G1" 4)}
wvAddSignal -win $_nWave6 -clear
wvAddSignal -win $_nWave6 -group {"G1" \
{/router_test_top/router_if/clk} \
{/router_test_top/router_if/din\[15:0\]} \
{/router_test_top/router_if/dout\[15:0\]} \
{/router_test_top/reset_if/reset_n} \
}
wvAddSignal -win $_nWave6 -group {"G2" \
}
wvSelectSignal -win $_nWave6 {( "G1" 4 )} 
wvSetPosition -win $_nWave6 {("G1" 4)}
wvGetSignalClose -win $_nWave6
wvSelectSignal -win $_nWave6 {( "G1" 2 )} 
wvSetPosition -win $_nWave6 {("G1" 2)}
wvExpandBus -win $_nWave6
wvSetPosition -win $_nWave6 {("G1" 20)}
wvSelectSignal -win $_nWave6 {( "G1" 4 )} 
wvSelectSignal -win $_nWave6 {( "G1" 13 )} 
wvScrollUp -win $_nWave6 2
wvScrollDown -win $_nWave6 6
wvSelectSignal -win $_nWave6 {( "G1" 19 )} 
wvSetPosition -win $_nWave6 {("G1" 19)}
wvExpandBus -win $_nWave6
wvSetPosition -win $_nWave6 {("G1" 36)}
wvSelectSignal -win $_nWave6 {( "G1" 19 )} 
wvSelectSignal -win $_nWave6 {( "G1" 31 )} 
pabCursorSelection -win $_pabWnd3 -cursorTime 32416.880545
verdiSetActWin -win $_tProtocolAnalyzer_3
pabClearObjSelection -win $_pabWnd3
pabCursorSelection -win $_pabWnd3 -cursorTime 24867.74398
pabSelectObject -win $_pabWnd3 -objId 31 -columnIndexes 0
wvSetCursor -win $_nWave6 23982.768455
verdiSetActWin -win $_nWave6
wvSetCursor -win $_nWave6 30676.857626
wvSetCursor -win $_nWave6 31468.171681
wvSetCursor -win $_nWave6 32195.325137
wvSetCursor -win $_nWave6 31510.945414
wvSetCursor -win $_nWave6 31446.784815
verdiSetActWin -win $_tProtocolAnalyzer_3
wvGetSignalOpen -win $_nWave6
wvGetSignalSetScope -win $_nWave6 "/_vcs_msglog"
wvGetSignalSetScope -win $_nWave6 "/router_test_top"
wvGetSignalSetScope -win $_nWave6 "/router_test_top/router_if"
wvGetSignalSetScope -win $_nWave6 "/router_test_top/router_if/oMonClk"
wvGetSignalSetScope -win $_nWave6 "/router_test_top/reset_if"
verdiSetActWin -win $_nWave6
wvGetSignalSetScope -win $_nWave6 "/router_test_top"
wvGetSignalSetScope -win $_nWave6 "/router_test_top/reset_if"
wvSetPosition -win $_nWave6 {("G1" 36)}
wvSetPosition -win $_nWave6 {("G1/reset_if" 0)}
wvAddSubGroup -win $_nWave6 -holdpost {reset_if}
wvAddSignal -win $_nWave6 "/router_test_top/reset_if/clk" \
           "/router_test_top/reset_if/reset_n"
wvSetPosition -win $_nWave6 {("G1/reset_if" 0)}
wvSetPosition -win $_nWave6 {("G1/reset_if" 2)}
wvGetSignalSetScope -win $_nWave6 "/router_test_top/router_if"
wvSetPosition -win $_nWave6 {("G1" 31)}
wvSetPosition -win $_nWave6 {("G1" 31)}
wvSetPosition -win $_nWave6 {("G1/router_if" 0)}
wvAddSubGroup -win $_nWave6 -holdpost {router_if}
wvAddSignal -win $_nWave6 "/router_test_top/router_if/clk" \
           "/router_test_top/router_if/frame_n\[15:0\]" \
           "/router_test_top/router_if/valid_n\[15:0\]" \
           "/router_test_top/router_if/din\[15:0\]" \
           "/router_test_top/router_if/dout\[15:0\]" \
           "/router_test_top/router_if/busy_n\[15:0\]" \
           "/router_test_top/router_if/valido_n\[15:0\]" \
           "/router_test_top/router_if/frameo_n\[15:0\]"
wvSetPosition -win $_nWave6 {("G1/router_if" 0)}
wvSetPosition -win $_nWave6 {("G1/router_if" 8)}
wvScrollUp -win $_nWave6 1
wvScrollUp -win $_nWave6 1
wvScrollDown -win $_nWave6 1
wvSetPosition -win $_nWave6 {("G1/router_if" 8)}
wvSetPosition -win $_nWave6 {("G1/router_if" 8)}
wvAddSignal -win $_nWave6 -clear
wvAddSignal -win $_nWave6 -group {"G1" \
{/router_test_top/router_if/clk} \
{/router_test_top/router_if/din\[15:0\]} \
{/router_test_top/router_if/din\[15\]} \
{/router_test_top/router_if/din\[14\]} \
{/router_test_top/router_if/din\[13\]} \
{/router_test_top/router_if/din\[12\]} \
{/router_test_top/router_if/din\[11\]} \
{/router_test_top/router_if/din\[10\]} \
{/router_test_top/router_if/din\[9\]} \
{/router_test_top/router_if/din\[8\]} \
{/router_test_top/router_if/din\[7\]} \
{/router_test_top/router_if/din\[6\]} \
{/router_test_top/router_if/din\[5\]} \
{/router_test_top/router_if/din\[4\]} \
{/router_test_top/router_if/din\[3\]} \
{/router_test_top/router_if/din\[2\]} \
{/router_test_top/router_if/din\[1\]} \
{/router_test_top/router_if/din\[0\]} \
{/router_test_top/router_if/dout\[15:0\]} \
{/router_test_top/router_if/dout\[15\]} \
{/router_test_top/router_if/dout\[14\]} \
{/router_test_top/router_if/dout\[13\]} \
{/router_test_top/router_if/dout\[12\]} \
{/router_test_top/router_if/dout\[11\]} \
{/router_test_top/router_if/dout\[10\]} \
{/router_test_top/router_if/dout\[9\]} \
{/router_test_top/router_if/dout\[8\]} \
{/router_test_top/router_if/dout\[7\]} \
{/router_test_top/router_if/dout\[6\]} \
{/router_test_top/router_if/dout\[5\]} \
{/router_test_top/router_if/dout\[4\]} \
}
wvAddSignal -win $_nWave6 -group {"G1/router_if" \
{/router_test_top/router_if/clk} \
{/router_test_top/router_if/frame_n\[15:0\]} \
{/router_test_top/router_if/valid_n\[15:0\]} \
{/router_test_top/router_if/din\[15:0\]} \
{/router_test_top/router_if/dout\[15:0\]} \
{/router_test_top/router_if/busy_n\[15:0\]} \
{/router_test_top/router_if/valido_n\[15:0\]} \
{/router_test_top/router_if/frameo_n\[15:0\]} \
}
wvAddSignal -win $_nWave6 -group {"G1" {/router_test_top/router_if/dout\[3\]} \
{/router_test_top/router_if/dout\[2\]} \
{/router_test_top/router_if/dout\[1\]} \
{/router_test_top/router_if/dout\[0\]} \
{/router_test_top/reset_if/reset_n} \
}
wvAddSignal -win $_nWave6 -group {"G1/reset_if" \
{/router_test_top/reset_if/clk} \
{/router_test_top/reset_if/reset_n} \
}
wvAddSignal -win $_nWave6 -group {"G2" \
}
wvSetPosition -win $_nWave6 {("G1/router_if" 8)}
wvGetSignalClose -win $_nWave6
wvScrollDown -win $_nWave6 0
wvScrollDown -win $_nWave6 0
wvSetCursor -win $_nWave6 23833.060391 -snap {("router_if" 3)}
wvSelectSignal -win $_nWave6 {( "G1/router_if" 7 )} 
debExit
