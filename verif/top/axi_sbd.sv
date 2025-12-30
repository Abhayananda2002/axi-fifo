class axi_sbd extends uvm_scoreboard;

  `uvm_component_utils(axi_sbd)
`NEW_COMP
  uvm_analysis_imp#(axi_tx,axi_sbd)sbd_imp;
 axi_tx expected_output;
axi_tx actual_output;
axi_tx sbd_mem[$];

 axi_tx tx,tx_t[$];
 function void build();
   sbd_imp=new("sbd_imp",this);
   //tx=axi_tx::type_id::create("tx");
   
endfunction


task run_phase(uvm_phase phase);
forever begin
wait(tx_t.size()>0);
tx=tx_t.pop_front();
if(tx.wr_rd_t==WRITE)
begin
sbd_mem.push_back(tx);
end
else begin
wait(sbd_mem.size>0);
expected_output=sbd_mem.pop_front();
$display("expext_op=%h",expected_output);

actual_output=tx;
$display("actual_op=%h",actual_output);
foreach(actual_output.dataQ[i])begin
if(expected_output.dataQ[i]==actual_output.dataQ[i])begin
$display("expected_output=%h actual_output=%h",expected_output,actual_output);
common::match_ct++;
end
else begin
$display("expected_output=%h actual_output=%h",expected_output,actual_output);
common::mismatch_ct++;
end
end
end
end



endtask

  function void write(axi_tx t);
  tx_t.push_back(t);
 // tx.print();
  endfunction
endclass


