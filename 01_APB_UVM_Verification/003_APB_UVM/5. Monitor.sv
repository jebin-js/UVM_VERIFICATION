
`include "uvm_macros.svh"
import uvm_pkg::*;

class apb_monitor extends uvm_monitor;

  `uvm_component_utils(apb_monitor)

  virtual inter vif;

  // Analysis port to send transactions
  uvm_analysis_port #(apb_sequence_item) mon_ap;

  function new(string name = "apb_monitor",
               uvm_component parent = null);

    super.new(name, parent);

    mon_ap = new("mon_ap", this);

  endfunction

  task run_phase(uvm_phase phase);

    apb_sequence_item trans;

    forever begin

      @(vif.mon_cb);

      if (vif.mon_cb.PSEL &&
          vif.mon_cb.PENABLE &&
          vif.mon_cb.PREADY) begin

        trans = apb_sequence_item::type_id::create("trans");

        trans.req_addr  = vif.mon_cb.PADDR;
        trans.req_write = vif.mon_cb.PWRITE;
        trans.req_wdata = vif.mon_cb.PWDATA;
        trans.read_data = vif.mon_cb.PRDATA;
        trans.error     = vif.mon_cb.PSLVERR;

        mon_ap.write(trans);

      end

    end

  endtask

endclass
