class axi_sequence extends uvm_sequence #(axi_tx);
  `uvm_object_utils(axi_sequence)
    `NEW_OBJ
  task body();
  endtask
endclass





class seq_wr extends axi_sequence;
  `uvm_object_utils(seq_wr)
    `NEW_OBJ
    
 axi_tx tx;
  task body();
 tx=axi_tx::type_id::create("tx");
`uvm_do_with(req,{req.wr_rd_t==1;})

  endtask
endclass
class seq_wr_rd extends axi_sequence;
  `uvm_object_utils(seq_wr_rd)
    `NEW_OBJ
    
 int wr_count;
 int rd_count;
  
axi_tx tx,tx_t[$];
task body();
uvm_config_db#(int)::get(null,get_full_name(),"wr_count",wr_count);
uvm_config_db#(int)::get(null,get_full_name(),"rd_count",rd_count);



tx=axi_tx::type_id::create("tx");
repeat(wr_count)begin
`uvm_do_with(req,{req.wr_rd_t==1;})
tx_t.push_back(req);
end
repeat(rd_count)begin
tx=tx_t.pop_front();
`uvm_do_with(req,{req.wr_rd_t==0;
                   req.addr==tx.addr;
						 req.id==tx.id;
						 req.burst_size==tx.burst_size;
						 req.burst_len==tx.burst_len;
						 req.burst_type_t==tx.burst_type_t;
						})
end

endtask




endclass





