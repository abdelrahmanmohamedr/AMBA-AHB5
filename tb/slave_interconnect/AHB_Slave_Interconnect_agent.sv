////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_Slave_Interconnect_agent
////////////////////////////////////////////////////////////////////////////////

package AHB_Slave_Interconnect_agent_pkg;

    // Import UVM and related packages
    import uvm_pkg::*;
    import AHB_Slave_Interconnect_sequencer_pkg::*;
    import AHB_Slave_Interconnect_monitor_pkg::*;
    import AHB_Slave_Interconnect_driver_pkg::*;
    import AHB_Slave_Interconnect_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // AHB top TX agent class extending uvm_agent
    class AHB_Slave_Interconnect_agent_class extends uvm_agent;

        // Factory registration
        `uvm_component_utils(AHB_Slave_Interconnect_agent_class);

        // Component declarations
        AHB_Slave_Interconnect_driver_class          agent_driver;
        AHB_Slave_Interconnect_monitor_class         agent_monitor;
        AHB_Slave_Interconnect_sequence_item_class   agent_sequence_item;
        AHB_Slave_Interconnect_sequencer_class       agent_sequencer;

        // Virtual interface
        virtual AHB_interface agent_interface;

        // Analysis port declaration
        uvm_analysis_port#(AHB_Slave_Interconnect_sequence_item_class) agent_analysis_port;

        // Constructor
        function new(string name = "AHB_Slave_Interconnect_agent_class", uvm_component parent = null);
            super.new(name, parent);
        endfunction // new()

        // Build phase: create components
        function void build_phase(uvm_phase phase);
            super.build_phase(phase);

            agent_driver        = AHB_Slave_Interconnect_driver_class::type_id::create("agent_driver", this);
            agent_monitor       = AHB_Slave_Interconnect_monitor_class::type_id::create("agent_monitor", this);
            agent_sequencer     = AHB_Slave_Interconnect_sequencer_class::type_id::create("agent_sequencer", this);

            agent_analysis_port = new("agent_analysis_port", this);

            uvm_config_db#(virtual AHB_interface)::get(this, "", "int", agent_interface);
        endfunction // build_phase()

        // Connect phase: connect TLM ports and interfaces
        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);

            agent_driver.seq_item_port.connect(agent_sequencer.seq_item_export);

            agent_monitor.monitor_interface = agent_interface;
            agent_driver.driver_interface   = agent_interface;

            agent_monitor.monitor_analysis_port.connect(agent_analysis_port);
        endfunction // connect_phase()

    endclass // AHB_Slave_Interconnect_agent_class

endpackage // AHB_Slave_Interconnect_agent_pkg


