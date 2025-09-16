////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_Slave_Interconnect_test
////////////////////////////////////////////////////////////////////////////////

package AHB_Slave_Interconnect_test_pkg;

    // Import UVM and related packages
    import uvm_pkg::*;
    import AHB_Slave_Interconnect_enviroment_pkg::*;
    import AHB_Slave_Interconnect_sequence_pkg::*;
    `include "uvm_macros.svh";

    // AHB TX test class extending uvm_test
    class AHB_Slave_Interconnect_test_class extends uvm_test;

        // Factory registration
        `uvm_component_utils(AHB_Slave_Interconnect_test_class);

        // Environment and sequence declarations
        AHB_Slave_Interconnect_enviroment_class test_enviroment;
        AHB_Slave_Interconnect_sequence_class test_sequence;

        // Constructor
        function new(string name = "AHB_Slave_Interconnect_test_class" , uvm_component parent = null);
            super.new(name,parent);
        endfunction //new()

        // Build phase
        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            test_enviroment = AHB_Slave_Interconnect_enviroment_class::type_id::create("test_enviroment" ,this);
            test_sequence = AHB_Slave_Interconnect_sequence_class::type_id::create("test_sequence");
        endfunction //build_phase()

        // Run phase
        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            phase.raise_objection(this);
            test_sequence.start(test_enviroment.enviroment_agent.agent_sequencer);
            `uvm_info("run_phase","finish first test",UVM_MEDIUM);
            phase.drop_objection(this);
        endtask //run_phase()

    endclass //AHB_Slave_Interconnect_test_class

endpackage
