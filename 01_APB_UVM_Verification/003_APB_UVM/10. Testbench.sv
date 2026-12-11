`include "interface.sv"
  
module tb_top;

  import uvm_pkg::*;
  `include "uvm_macros.svh"

  bit CLK = 0;

  always #5 CLK = ~CLK;

  inter intf(CLK);

  initial begin
    intf.PRESETn = 0;
    #20;
    intf.PRESETn = 1;
  end

  initial begin
    uvm_config_db #(virtual inter)::set(
      null,
      "*",
      "vif",
      intf
    );

    run_test("apb_test");
  end
  
  apb_top dut (
  .CLK       (CLK),
  .PRESETn   (intf.PRESETn),

  .transfer  (intf.transfer),
  .req_addr  (intf.req_addr),
  .req_write (intf.req_write),
  .req_wdata (intf.req_wdata),

  .done      (intf.done),
  .read_data (intf.read_data),
  .error     (intf.error),

  .PSEL      (intf.PSEL),
  .PENABLE   (intf.PENABLE),
  .PWRITE    (intf.PWRITE),
  .PADDR     (intf.PADDR),
  .PWDATA    (intf.PWDATA),
  .PRDATA    (intf.PRDATA),
  .PREADY    (intf.PREADY),
  .PSLVERR   (intf.PSLVERR)
);

endmodule
