
`include "uvm_macros.svh"
import uvm_pkg::*;

class apb_scoreboard extends uvm_scoreboard;

  `uvm_component_utils(apb_scoreboard)

  // Receives transactions from the monitor
  uvm_analysis_imp #(apb_sequence_item, apb_scoreboard) analysis_export;

  // Reference register storage
  bit [31:0] expected_mem [bit [31:0]];

  function new(string name = "apb_scoreboard",
               uvm_component parent = null);

    super.new(name, parent);

    analysis_export = new("analysis_export", this);

  endfunction


  // Called automatically when monitor sends a transaction
  function void write(apb_sequence_item trans);

    if (trans.req_write) begin

      // Store expected write data
      expected_mem[trans.req_addr] = trans.req_wdata;

      `uvm_info("SCOREBOARD",
                $sformatf("WRITE: Addr=%0h Data=%0h",
                          trans.req_addr, trans.req_wdata),
                UVM_MEDIUM)

    end
    else begin

      // Compare read data with expected data
      if (expected_mem.exists(trans.req_addr)) begin

        if (trans.read_data == expected_mem[trans.req_addr]) begin

          `uvm_info("SCOREBOARD",
                    $sformatf("READ PASS: Addr=%0h Data=%0h",
                              trans.req_addr, trans.read_data),
                    UVM_MEDIUM)

        end
        else begin

          `uvm_error("SCOREBOARD",
                     $sformatf("READ FAIL: Addr=%0h Expected=%0h Actual=%0h",
                               trans.req_addr,
                               expected_mem[trans.req_addr],
                               trans.read_data))

        end

      end
      else begin

        `uvm_warning("SCOREBOARD",
                     $sformatf("Read from address %0h without a previous write",
                               trans.req_addr))

      end

    end

  endfunction

endclass
