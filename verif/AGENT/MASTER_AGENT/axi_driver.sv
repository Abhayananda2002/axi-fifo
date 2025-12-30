class axi_driver extends uvm_driver#(axi_tx);
`uvm_component_utils(axi_driver)
`NEW_COMP
axi_tx tx;
virtual axi_interface vif;

 function void build();
	 tx=axi_tx::type_id::create("tx");
	 if(!uvm_config_db#(virtual axi_interface)::get(this,"","vif",vif))begin
		 `uvm_error("interface at driver","retrieval failed")
	 end
 endfunction

task run_phase(uvm_phase phase);
wait(vif.arst==0);
	forever begin
   seq_item_port.get_next_item(req);
	 drive(req);
	 req.print();
	 seq_item_port.item_done();
 end
endtask


function void connect();
endfunction
task drive(axi_tx tx);
case(tx.wr_rd_t)
	WRITE:begin
    write_addr_phase(tx);
    write_data_phase(tx);
    write_resp_phase(tx);
	end
	READ:begin
    read_addr_phase(tx);
    read_resp_phase(tx);

	end
	endcase
endtask

   task write_addr_phase(axi_tx tx);
    @(posedge vif.aclk);
    vif.awaddr=tx.addr;
	 vif.awid   =tx.id;
   vif.awlen  =tx.burst_len;
   vif.awsize =tx.burst_size;
	 vif.awburst=tx.burst_type_t;
	 vif.awvalid=1;
	 wait(vif.awready==1)
  @(posedge vif.aclk);
 vif.awaddr=0;
 vif.awid=0;
 vif.awlen =0; 
 vif.awsize=0; 
// vif.awburst=0;
 vif.awvalid<=0;
endtask




   task write_data_phase(axi_tx tx);
      for(int i=0;i<=tx.burst_len;i++ )begin
		@(posedge vif.aclk);
		vif.wdata=tx.dataQ.pop_front();
		 vif.wid=tx.id;
		  vif.wlast=(i==tx.burst_len)?1:0;
		 vif.wvalid=1;	
		 wait(vif.wready==1);
		 @(posedge vif.aclk);
		 vif.wvalid=0; 	
		end
		@(posedge vif.aclk);
		// vif.wvalid=0;
		//vif.wready=0;
		 vif.wlast=0;
		 vif.wid=0;
		 vif.wdata=0;
	 
	 endtask
      task write_resp_phase(axi_tx tx);
           vif.bready=1;
           for(int i=0;i<tx.burst_len+1;i++)begin 
          // @(posedge vif.aclk);
           vif.bid=tx.id;
           if(i==tx.burst_len)begin
           wait(vif.bvalid==1);
            end
          end
          @(posedge vif.aclk); 
          vif.bid=0;
          vif.bready=0;
  endtask

   task read_addr_phase(axi_tx tx);
    @(posedge vif.aclk); 
	vif.arvalid=1;
   vif.arid   =tx.id            ;   
	vif.araddr =tx.addr          ; 
   vif.arlen  =tx.burst_len     ;  
   vif.arsize =tx.burst_size    ; 
   vif.arburst=tx.burst_type_t  ;
	wait(vif.arready==1);
    @(posedge vif.aclk);
    vif.arvalid=0;
   endtask


	
task read_resp_phase(axi_tx tx);
      for(int i=0;i<=tx.burst_len;i++ )begin
    vif.rready=1;
	wait(vif.rvalid==1);
	 vif.rid=tx.id;
 repeat(2)@(posedge vif.aclk);
end
  	vif.rready=0;
endtask
endclass


