`include "uvm_macros.svh"
import uvm_pkg::*;

class apb_driver extends uvm_driver #(apb_sequence_item);
  
  `uvm_component_utils(apb_driver)
  virtual inter vif;
  
  function new( string name = "apb_driver",  uvm_component parent = null);
    
    super.new (name, parent);
    
  endfunction
  
  task run_phase (uvm_phase phase);
    
    apb_sequence_item req;
    
    forever begin
      
      seq_item_port.get_next_item(req);
      
      @(vif.drv_cb);
      
      vif.drv_cb.transfer <= 1'b1;
      vif.drv_cb.req_addr <= req.req_addr;
      vif.drv_cb.req_write <= req.req_write;
      vif.drv_cb.req_wdata <= req.req_wdata;
      
      wait (vif.done == 1'b1);
      
       @(vif.drv_cb);
       vif.drv_cb.transfer <= 1'b0;
      
       seq_item_port.item_done();

    end
    

  endtask

endclass
      
  
