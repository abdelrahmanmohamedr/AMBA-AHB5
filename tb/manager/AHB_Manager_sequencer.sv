////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_Manager_sequencer
////////////////////////////////////////////////////////////////////////////////

package AHB_Manager_sequencer_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import AHB_Manager_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // AHB TX sequencer class extending uvm_sequencer
    class AHB_Manager_sequencer_class extends uvm_sequencer #(AHB_Manager_sequence_item_class);

        // Factory registration
        `uvm_component_utils(AHB_Manager_sequencer_class);

        // Constructor
        function new(string name = "AHB_Manager_sequencer_class" , uvm_component parent = null);
            super.new(name,parent);
        endfunction //new()

    endclass //AHB_Manager_sequencer_class

endpackage //AHB_Manager_sequencer_pkg
