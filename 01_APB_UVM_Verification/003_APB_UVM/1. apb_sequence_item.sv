`include "uvm_macros.svh"
import uvm_pkg::*;

class apb_sequence_item extends uvm_sequence_item;
  
  rand bit [31:0] req_addr;
rand bit        req_write;
rand bit [31:0] req_wdata;

bit [31:0] read_data;
bit        error;
  
  `uvm_object_utils_begin (apb_sequence_item)
  `uvm_field_int(req_addr, UVM_DEFAULT)
  `uvm_field_int(req_write, UVM_DEFAULT)
  `uvm_field_int(req_wdata, UVM_DEFAULT)
  `uvm_field_int(read_data, UVM_DEFAULT)
  `uvm_field_int(error, UVM_DEFAULT)
  `uvm_object_utils_end
  

  
  function new (string name = "apb_sequence_item");
    super.new(name);
  endfunction
  
  
endclass
