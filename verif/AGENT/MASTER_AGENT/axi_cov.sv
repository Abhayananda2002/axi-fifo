class axi_cov extends uvm_subscriber#(axi_tx);

`uvm_component_utils(axi_cov)
axi_tx tx; 

function void build();
  //tx=axi_tx::type_id::create("tx");
 endfunction

                                covergroup cgw;
                                      option.per_instance=1;
                                      
                                      coverpoint tx.addr
                                              {
                                              option.auto_bin_max=8;
                                                 }
                                            
                                   
											coverpoint tx.burst_len;  
                                        //  {
                                         // option.auto_bin_max=tx.burst_len;
                                          //}
                                   coverpoint tx.burst_size;
                                         //{
                                         //option.auto_bin_max=tx.burst_size;
                                         //}
                                   
                                   coverpoint tx.burst_type_t;
                                   //      {
                                   //      bins FIXED={2'b00};
                                   //      bins INCR={2'b01};
                                   //      bins WRAP={2'b10};
                                   //      bins RSRVD={2'b11};
                                    //  }                                   
                                   coverpoint tx.id;
                                        //{
                                         //option.auto_bin_max=16;
                                         //}
                                   
                                   coverpoint tx.wr_rd_t      
                                        {                                
                                        bins WRITE={1'b1};               
                                         bins READ={1'b0};            
                                        }                                
                                  endgroup
                                   
  
          function new(string name,uvm_component parent);
            super.new(name,parent);
          cgw=new();
  
          endfunction
             
                                 
 virtual function void write(axi_tx t);
 //axi_tx tx;
 tx=t; 
 cgw.sample();
 //tx.print();
 endfunction

endclass                                                                                             

