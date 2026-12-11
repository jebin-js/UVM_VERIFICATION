`include "uvm_macros.svh"
import uvm_pkg::*;

class apb_sequence extends uvm_sequence #(apb_sequence_item);
  
  `uvm_object_utils (apb_sequence)
  
  function new(string name = 'apb_sequence');
    
    super.new(name);
    
    endfunction
  
    task body();

    apb_sequence_item req;

    repeat (10) begin

      req = apb_sequence_item::type_id::create("req");

      start_item(req);

      if (!req.randomize())
        `uvm_error("APB_SEQ", "Randomization failed")

      finish_item(req);

    end

  endtask

endclass
