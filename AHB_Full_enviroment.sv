////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_FULL_enviroment
////////////////////////////////////////////////////////////////////////////////

package AHB_FULL_enviroment_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import AHB_FULL_agent_pkg::*;
    import AHB_FULL_scoreboard_pkg::*;
    import AHB_FULL_coverage_pkg::*;
    `include "uvm_macros.svh";

    // AHB_FULL TX environment class extending uvm_env
    class AHB_FULL_enviroment_class extends uvm_env;

        // Factory registration
        `uvm_component_utils(AHB_FULL_enviroment_class);

        // Agent, scoreboard, and coverage declarations
        AHB_FULL_agent_class enviroment_agent;
        AHB_FULL_scoreboard_class enviroment_scoreboard;
        AHB_FULL_coverage_class enviroment_coverage;

        // Constructor
        function new(string name = "AHB_FULL_enviroment_class" , uvm_component parent = null);
            super.new(name,parent);
        endfunction //new()

        // Build phase
        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            enviroment_agent = AHB_FULL_agent_class::type_id::create("enviroment_agent" , this);
            enviroment_scoreboard = AHB_FULL_scoreboard_class::type_id::create("enviroment_scoreboard" , this);
            enviroment_coverage = AHB_FULL_coverage_class::type_id::create("enviroment_coverage" , this);
        endfunction //build_phase()

        // Connect phase
        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            enviroment_agent.agent_analysis_port.connect(enviroment_scoreboard.scoreboard_analysis_export);
            enviroment_agent.agent_analysis_port.connect(enviroment_coverage.coverage_analysis_export);
        endfunction //connect_phase()

    endclass //AHB_FULL_enviroment_class

endpackage //AHB_FULL_enviroment_pkg