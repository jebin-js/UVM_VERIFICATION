
`include "uvm_macros.svh"
import uvm_pkg::*;

class apb_env extends uvm_env;

  `uvm_component_utils(apb_env)

  // Component handles
  apb_agent      agent;
  apb_scoreboard scoreboard;


  // Constructor
  function new(string name = "apb_env",
               uvm_component parent = null);

    super.new(name, parent);

  endfunction


  // Build phase: Create agent and scoreboard
  function void build_phase(uvm_phase phase);

    super.build_phase(phase);

    agent = apb_agent::type_id::create("agent", this);

    scoreboard = apb_scoreboard::type_id::create("scoreboard", this);

  endfunction


  // Connect phase: Connect monitor to scoreboard
  function void connect_phase(uvm_phase phase);

    super.connect_phase(phase);

    agent.mon.mon_ap.connect(scoreboard.analysis_export);

  endfunction

endclass
