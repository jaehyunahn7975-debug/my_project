verdiSetActWin -dock widgetDock_<Decl._Tree>
simSetSimulator "-vcssv" -exec "/DATA/home/edu013/ssuvm/sim/simv" -args \
           "+ntb_random_seed=1 +UVM_TESTNAME=ubus_slave_test +UVM_VERBOSITY=UVM_HIGH + + +UVM_TR_RECORD +UVM_LOG_RECORD"
debImport "-dbdir" "/DATA/home/edu013/ssuvm/sim/simv.daidir"
debLoadSimResult /DATA/home/edu013/ssuvm/sim/test.fsdb
wvCreateWindow
srcHBSelect "ubus_tb_top.vif" -win $_nTrace1
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "ubus_tb_top.vif" -win $_nTrace1
srcHBAddObjectToWave -clipboard
wvDrop -win $_nWave2
wvSetCursor -win $_nWave2 4845.740103 -snap {("G2" 0)}
wvZoomOut -win $_nWave2
verdiSetActWin -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvSelectSignal -win $_nWave2 {( "vif(ubus_if)" 6 )} 
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
debExit
