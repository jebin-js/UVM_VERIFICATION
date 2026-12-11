interface inter(input logic CLK);

  logic PRESETn;

  // Request signals: Testbench -> APB master
  logic        transfer;
  logic [31:0] req_addr;
  logic        req_write;
  logic [31:0] req_wdata;

  // Response signals: APB master -> Testbench
    logic        done;
    logic [31:0] read_data;
    logic        error;
  //APB signals
    logic        PSEL;
    logic        PENABLE;
    logic        PWRITE;
    logic [31:0] PADDR;
    logic [31:0] PWDATA;
    logic [31:0] PRDATA;
    logic        PREADY;
    logic        PSLVERR;
  
clocking drv_cb @(posedge CLK);
    default input #1step output #0;

    output transfer;
    output req_addr;
    output req_write;
    output req_wdata;

endclocking

  clocking mon_cb @(posedge CLK);

    default input #1step;

    input done;
    input read_data;
    input error;

    input PSEL;
    input PENABLE;
    input PWRITE;
    input PADDR;
    input PWDATA;
    input PREADY;
    input PRDATA;
    input PSLVERR;

endclocking
  
 
endinterface
