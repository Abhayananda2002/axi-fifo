class axi_sagent extends uvm_agent;
`uvm_component_utils(axi_sagent)
`NEW_COMP

axi_responder resp;
axi_monitor   smon;
 function void build();
	 resp=axi_responder::type_id::create("resp",this);
	 smon=axi_monitor::type_id::create("smon",this);
 endfunction
function void connect();
endfunction


endclass
