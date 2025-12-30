import uvm_pkg::*;
`include "uvm_pkg.sv"
`include "common.sv"
`include "axi_interface.sv"
`include "axi_tx.sv"
`include "../AGENT/MASTER_AGENT/axi_monitor.sv"
`include "../AGENT/MASTER_AGENT/axi_driver.sv"
`include "../AGENT/MASTER_AGENT/axi_sequence.sv"
`include "../AGENT/MASTER_AGENT/axi_sequencer.sv"
`include "../AGENT/MASTER_AGENT/axi_cov.sv"
`include "../AGENT/MASTER_AGENT/axi_magent.sv"
`include "../AGENT/SLAVE_AGENT/axi_responder.sv"
`include "../AGENT/SLAVE_AGENT/axi_sagent.sv"
`include "axi_sbd.sv"
`include "axi_env.sv"
`include "axi_test.sv"

module top;
bit aclk,arst;
axi_interface pif(.aclk(aclk),.arst(arst));

always #5 aclk=~aclk;

initial begin
aclk=0;
arst=1;
repeat(2)@(posedge aclk);
arst=0;
end

initial begin
uvm_config_db#(virtual axi_interface)::set(uvm_root::get(),"*","vif",pif);
end



initial begin
	run_test(" ");
end


endmodule

