`include "uvm_macros.svh"
import uvm_pkg::*;

class apb_agent extends uvm_agent;

  `uvm_component_utils(apb_agent)

  // Component handles
  apb_sequencer seqr;
  apb_driver    drv;
  apb_monitor   mon;


  // Constructor
  function new(string name = "apb_agent",
               uvm_component parent = null);

    super.new(name, parent);

  endfunction


  // Build phase: Create components
  function void build_phase(uvm_phase phase);

    super.build_phase(phase);

    seqr = apb_sequencer::type_id::create("seqr", this);
    drv  = apb_driver::type_id::create("drv", this);
    mon  = apb_monitor::type_id::create("mon", this);

  endfunction


  // Connect phase: Connect components
  function void connect_phase(uvm_phase phase);

    super.connect_phase(phase);

    drv.seq_item_port.connect(seqr.seq_item_export);

  endfunction

endclass
