class axi_tx extends uvm_sequence_item;
 
	rand wr_rd wr_rd_t;
	rand bit[3:0] burst_len;
	rand bit[2:0] burst_size;
 rand burst_type burst_type_t;
  rand bit[3:0] id;
	rand bit[`ADDR_WIDTH-1:0]addr;
 rand bit[`WIDTH-1:0]dataQ[$];
  bit[`WIDTH-1:0]respQ[$];


	`uvm_object_utils_begin(axi_tx)
  `uvm_field_int(burst_len,UVM_ALL_ON)
  `uvm_field_int(burst_size,UVM_ALL_ON)
  `uvm_field_enum(burst_type,burst_type_t,UVM_ALL_ON)
  `uvm_field_int(id,UVM_ALL_ON)
  `uvm_field_int(addr,UVM_ALL_ON)
  `uvm_field_queue_int(dataQ,UVM_ALL_ON)
  `uvm_field_queue_int(respQ,UVM_ALL_ON)
  `uvm_object_utils_end
`NEW_OBJ
 constraint a_c
 {
dataQ.size()==burst_len+1; 
 }


constraint b_c
{
 //respQ.size()==burst_len+1;
burst_type_t!=RSRVD;
soft burst_type_t==INCR;
 unique{id};
}

constraint d_c
{
soft burst_size==$clog2(`WIDTH/8);
burst_len inside {1,3,7,15};


}

endclass
