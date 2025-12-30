
`define ADDR_WIDTH 32
`define WIDTH      32
`define STRB_WIDTH `WIDTH/8 

typedef enum bit[1:0]
             {
							 FIXED=2'b00,
							 INCR,
							 WRAP,
							 RSRVD

	}burst_type;

typedef enum bit {READ=0,WRITE}wr_rd;

typedef enum bit[1:0]{OKAY=2'b00,
                       EXOKAY,
							  SLVERR,
							  DECERR

}resp_enum;


`define NEW_OBJ\
function new(string name="");\
	super.new(name);\
endfunction\

`define NEW_COMP\
function new(string name,uvm_component parent);\
  super.new(name,parent);\
endfunction\

class common;
static int match_ct;
static int mismatch_ct;

endclass

