interface axi_interface(input bit aclk,arst);
//write address channel
   bit [`ADDR_WIDTH-1:0]awaddr;
	 bit awvalid;
	 bit awready;
	 bit[3:0]awid;
   bit [3:0]awlen;
   bit [2:0]awsize;
	 burst_type awburst;
//write data channel
	 bit wvalid;
	 bit wready;
	 bit [`WIDTH-1:0]wdata;
	 bit [`STRB_WIDTH-1:0]wstrb;
	 bit wlast;
	 bit [3:0]wid;
   

	 //write response channel
	  bit bvalid;
		bit bready;
		resp_enum bresp;
		bit [3:0]bid;
   

		//read address channel
    
		
   bit [`ADDR_WIDTH-1:0]araddr;
	 bit arvalid;
	 bit arready;
	 bit[3:0]arid;
   bit [3:0]arlen;
   bit [2:0]arsize;
	 burst_type arburst;

   //read data channel
	 bit rvalid;
	 bit rready;
	 bit [`WIDTH-1:0]rdata;
	 bit rlast;
	bit [3:0]rid;
   resp_enum rresp;

clocking drv_cb @(posedge aclk);
default input #0 output #1;
//write address channel
output awaddr; 
output awvalid;
input awready;
output awid;
output awlen;
output awsize;
//output awburst;

//write data channel
output wvalid;
input wready;
output wdata;
output wstrb;
output wlast;
output wid;

	 //write response channel
input bvalid;
output bready;
input bresp;    
output bid;

		//read address channel
   input araddr;
	 input arvalid;
	 output arready;
	 input arid;
   input  arlen;
   input  arsize;
	 //input arburst;

   //read data channel
	output rvalid;
	input rready;
	input rdata;
	input rlast;
	input rid;


endclocking



clocking resp_cb @(posedge aclk);

endclocking

endinterface

