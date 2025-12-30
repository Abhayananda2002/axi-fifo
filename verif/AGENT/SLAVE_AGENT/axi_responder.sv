class axi_responder extends uvm_component;
   `uvm_component_utils(axi_responder)
   `NEW_COMP

   axi_tx wr_tx[15:0];
	axi_tx rd_tx[15:0];
virtual axi_interface vif;
bit[7:0] mem[int];
function void build();
for(int i=0;i<16;i++)begin
wr_tx[i]=axi_tx::type_id::create("wr_tx[i]");
rd_tx[i]=axi_tx::type_id::create("rd_tx[i]");
end
if(!uvm_config_db#(virtual axi_interface)::get(this,"","vif",vif))begin
		 `uvm_error("interface at responder","retrieval failed")
	 end

endfunction


task run_phase(uvm_phase phase);
	forever begin
                    	//write address

                    @(posedge vif.aclk);
                    if(vif.awvalid)begin
                    vif.awready=1;
                    wr_ad();
                    end
                    else
                    vif.awready=0;

           //write data
         if(vif.wvalid)begin
         vif.wready=1;
         wr_dt();
         //data execution 
         end
         else
         vif.wready=0;

                           //write response    
                         if(vif.bready)begin
                          vif.bvalid=1;
								  vif.bresp=2'b00;
                       end
                          else begin
                          vif.bvalid=0;
								  vif.bresp=2'b01;
                          end

         //read adress
         if(vif.arvalid)begin
          vif.arready=1;
         rd_ad();
         end
         
         else
         vif.arready=0;
                   //read response
						 if(vif.rready)begin
                   rd_rp();
						 end
                 else begin
          vif.rvalid=0;
						  //vif.bresp=2'b10;
					  end
                      


  end
endtask
           task wr_ad();
           //vif.awid=wr_tx.id;
           wr_tx[vif.awid].addr=vif.awaddr;
           wr_tx[vif.awid].burst_len=vif.awlen;
           wr_tx[vif.awid].burst_size=vif.awsize;
           wr_tx[vif.awid].burst_type_t=vif.awburst;
           endtask
task wr_dt();

	mem[wr_tx[vif.wid].addr]=  vif.wdata[7:0];
    mem[wr_tx[vif.wid].addr+1]=vif.wdata[15:8];
    mem[wr_tx[vif.wid].addr+2]=vif.wdata[23:16];
    mem[wr_tx[vif.wid].addr+3]=vif.wdata[31:24];

    wr_tx[vif.wid].addr+=4;
	 
  //  $display("mem=%p",mem);
endtask
                          task rd_ad();
                              rd_tx[vif.arid].addr        = vif.araddr ;        
                              rd_tx[vif.arid].burst_len   = vif.arlen  ;
                              rd_tx[vif.arid].burst_size  = vif.arsize ;   
                              rd_tx[vif.arid].burst_type_t= vif.arburst;
                           endtask
         
          task rd_rp();
          //mem[rd_tx[vif.rid]]=mem[wr_tx[vif.wid]];
          for(int i=0;i<=vif.arlen;i++)begin
          @(posedge vif.aclk);
			vif.rvalid=1;
          @(posedge vif.aclk);
          vif.rdata =  { mem[rd_tx[vif.rid].addr+3],

		                       mem[rd_tx[vif.rid].addr+2],
		                       mem[rd_tx[vif.rid].addr+1],
                             mem[rd_tx[vif.rid].addr]};
          rd_tx[vif.rid].addr+=4;
          	vif.rlast=(i==vif.arlen)?1:0;
         if(vif.rlast) vif.rresp=2'b00;
         	else
			vif.rresp=2'b01;
           @(posedge vif.aclk);
                    vif.rvalid=0;
            end
		          
          endtask 



endclass
