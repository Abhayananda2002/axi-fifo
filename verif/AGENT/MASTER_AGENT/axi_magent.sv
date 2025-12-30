class axi_magent extends uvm_agent;
`uvm_component_utils(axi_magent)
`NEW_COMP

 axi_sequencer sqr;
 axi_driver    drv;
 axi_cov       cov;
 axi_monitor       m_mon;

 function void build();
	 sqr=axi_sequencer::type_id::create("sqr",this);
	 drv=axi_driver   ::type_id::create("drv",this);
	 cov=axi_cov      ::type_id::create("cov",this);
	 m_mon=axi_monitor::type_id::create("m_mon",this);
 endfunction
function void connect();
drv.seq_item_port.connect(sqr.seq_item_export);
endfunction


endclass
