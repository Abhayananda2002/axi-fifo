class axi_monitor extends uvm_monitor;

`uvm_component_utils(axi_monitor)
`NEW_COMP
axi_tx wr_tx[15:0],rd_tx[15:0];
virtual axi_interface vif;
uvm_analysis_port#(axi_tx) ap_port;
 function void build();
	 ap_port=new("ap_port",this);
//for(int i=0;i<16;i++)begin
//wr_tx[i]=axi_tx::type_id::create($sformatf("wr_tx[%d]",i));
//rd_tx[i]=axi_tx::type_id::create($sformatf("rd_tx[%d]",i));
//end

if(!uvm_config_db#(virtual axi_interface)::get(this,"","vif",vif))begin
`uvm_error("axi_monitor","retrieval of interface at monitor failed")
end


endfunction

task run_phase(uvm_phase phase);
forever begin
@(negedge vif.aclk);#1;
    if(vif.awready && vif.awvalid)begin
          wr_tx[vif.awid]=axi_tx::type_id::create($sformatf("wr_tx[%d]",vif.awid));
          // wr_tx[vif.awid].wr_rd_t=0;
          wr_tx[vif.awid].addr        = vif.awaddr ;
          wr_tx[vif.awid].id          = vif.awid   ;
          wr_tx[vif.awid].burst_len   = vif.awlen  ;
          wr_tx[vif.awid].burst_size  = vif.awsize ;
    	    wr_tx[vif.awid].burst_type_t= vif.awburst;
				//$display("#########################monitor wr_tx addr##################### %d %t",vif.awid,	$time);
    end

		if(vif.wvalid && vif.wready)begin
				wr_tx[vif.wid].id=vif.wid;
				wr_tx[vif.wid].dataQ.push_back(vif.wdata);
		end
		if(vif.bvalid && vif.bready)begin
		$display("abhayaaaaaaaaaaaaaaa");
				//wr_tx[vif.bid]=tx;
				wr_tx[vif.bid].id=vif.bid;
				wr_tx[vif.bid].wr_rd_t=1;
				wr_tx[vif.bid].respQ.push_back(vif.bresp);
				$display("#########################monitor wr_tx##################### %t",$time);
				ap_port.write(wr_tx[vif.bid]);
				wr_tx[vif.bid].print();
				$display("#########################monitor wr_tx##################### %d %t",vif.bid,	$time);
			end


                if(vif.arvalid && vif.arready)begin
                   rd_tx[vif.arid]=axi_tx::type_id::create($sformatf("rd_tx[%d]",vif.arid));
                   //wr_tx[vif.awid].wr_rd_t=1;
                   rd_tx[vif.arid].addr        = vif.araddr ;
                	rd_tx[vif.arid].id          = vif.arid   ;
                   rd_tx[vif.arid].burst_len   = vif.arlen  ;
                   rd_tx[vif.arid].burst_size  = vif.arsize ;
                	rd_tx[vif.arid].burst_type_t= vif.arburst;
                   //rd_tx[vif.rid].id= vif.rid;
                   //$display("####### arrr#######  %d",vif.arid);
                   //tr=rd_tx[vif.arid];
                end



      if(vif.rvalid && vif.rready)begin
          //	rd_tx[vif.rid].id= vif.rid;
          //$display("##########mon  %d",vif.rid);
          rd_tx[vif.rid].dataQ.push_back(vif.rdata);
          rd_tx[vif.rid].respQ.push_back(vif.rresp);
			 if(vif.rlast==1)begin
          $display("#########################monitor rd_tx##################### %t",$time);
         rd_tx[vif.rid].print();
          ap_port.write(rd_tx[vif.rid]);
			 end
   end




end
endtask





endclass

