onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -group {GLOBAL SIGNALS} /top/pif/aclk
add wave -noupdate -group {GLOBAL SIGNALS} /top/pif/arst
add wave -noupdate -group {write address phase} /top/pif/awaddr
add wave -noupdate -group {write address phase} /top/pif/awvalid
add wave -noupdate -group {write address phase} /top/pif/awready
add wave -noupdate -group {write address phase} /top/pif/awid
add wave -noupdate -group {write address phase} /top/pif/awlen
add wave -noupdate -group {write address phase} /top/pif/awsize
add wave -noupdate -group {write address phase} /top/pif/awburst
add wave -noupdate -group {write data phase} /top/pif/wvalid
add wave -noupdate -group {write data phase} /top/pif/wready
add wave -noupdate -group {write data phase} /top/pif/wdata
add wave -noupdate -group {write data phase} /top/pif/wstrb
add wave -noupdate -group {write data phase} /top/pif/wlast
add wave -noupdate -group {write data phase} /top/pif/wid
add wave -noupdate -group {write response } /top/pif/bvalid
add wave -noupdate -group {write response } /top/pif/bready
add wave -noupdate -group {write response } /top/pif/bresp
add wave -noupdate -group {write response } /top/pif/bid
add wave -noupdate -group {read address phase} /top/pif/araddr
add wave -noupdate -group {read address phase} /top/pif/arvalid
add wave -noupdate -group {read address phase} /top/pif/arready
add wave -noupdate -group {read address phase} /top/pif/arid
add wave -noupdate -group {read address phase} /top/pif/arlen
add wave -noupdate -group {read address phase} /top/pif/arsize
add wave -noupdate -group {read address phase} /top/pif/arburst
add wave -noupdate -expand -group {read response phase} /top/pif/rvalid
add wave -noupdate -expand -group {read response phase} /top/pif/rready
add wave -noupdate -expand -group {read response phase} /top/pif/rdata
add wave -noupdate -expand -group {read response phase} /top/pif/rlast
add wave -noupdate -expand -group {read response phase} /top/pif/rid
add wave -noupdate -expand -group {read response phase} /top/pif/rresp
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {885 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ns} {3806 ns}
