class axi_test extends uvm_test;
`uvm_component_utils(axi_test)
`NEW_COMP

 axi_env env;

 function void build();
	 env=axi_env::type_id::create("env",this);
	 uvm_config_db#(int)::set(uvm_root::get(),"*","rd_count",5);
	 uvm_config_db#(int)::set(uvm_root::get(),"*","wr_count",5);
 endfunction

  function void end_of_elaboration_phase(uvm_phase phase);
	 uvm_top.print_topology();
 endfunction
function void report_phase(uvm_phase phase);
if(common::match_ct==0 && common::mismatch_ct!=0)
`uvm_info("TESTCASE FAILED",$sformatf("common::match_ct=%d common::mismatch_ct=%d",common::match_ct,common::mismatch_ct),UVM_NONE)
if(common::match_ct!=0 && common::mismatch_ct==0)
`uvm_info("TESTCASE PASSED",$sformatf("common::match_ct=%d common::mismatch_ct=%d",common::match_ct,common::mismatch_ct),UVM_NONE)
endfunction
endclass




class test_wr  extends axi_test;
`uvm_component_utils(test_wr)
`NEW_COMP


task run_phase(uvm_phase phase);

seq_wr seq=seq_wr::type_id::create("seq");
phase.raise_objection(this);
seq.start(env.magent.sqr);
phase.drop_objection(this);
phase.phase_done.set_drain_time(this,100);
endtask


endclass


class test_wr_rd  extends axi_test;
`uvm_component_utils(test_wr_rd)
`NEW_COMP


task run_phase(uvm_phase phase);

seq_wr_rd seq=seq_wr_rd::type_id::create("seq");
phase.raise_objection(this);
seq.start(env.magent.sqr);
phase.drop_objection(this);
phase.phase_done.set_drain_time(this,500);
endtask
endclass

