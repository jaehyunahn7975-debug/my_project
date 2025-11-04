verdiSetActWin -dock widgetDock_<Message>
simSetSimulator "-vcssv" -exec "/DATA/home/edu032/ssuvm_jh/ssuvm/sim/simv" -args \
           "+ntb_random_seed=1 +UVM_TESTNAME=ubus_read_test +UVM_VERBOSITY=UVM_HIGH + + +UVM_TR_RECORD +UVM_LOG_RECORD"
debImport "-dbdir" "/DATA/home/edu032/ssuvm_jh/ssuvm/sim/simv.daidir"
debLoadSimResult /DATA/home/edu032/ssuvm_jh/ssuvm/sim/test.fsdb
wvCreateWindow
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "ubus_tb_top.vif" -win $_nTrace1
srcHBAddObjectToWave -clipboard
wvDrop -win $_nWave2
wvZoomAll -win $_nWave2
verdiSetActWin -win $_nWave2
wvSetCursor -win $_nWave2 769523.809524 -snap {("vif(ubus_if)" 9)}
wvSetCursor -win $_nWave2 979288.582903 -snap {("vif(ubus_if)" 4)}
wvSetCursor -win $_nWave2 996672.403901 -snap {("vif(ubus_if)" 3)}
debExit
