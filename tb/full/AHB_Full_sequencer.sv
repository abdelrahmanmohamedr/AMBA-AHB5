////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_FULL_sequencer
////////////////////////////////////////////////////////////////////////////////

package AHB_FULL_sequencer_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import AHB_FULL_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // AHB_FULL TX sequencer class extending uvm_sequencer
    class AHB_FULL_sequencer_class extends uvm_sequencer #(AHB_FULL_sequence_item_class);

        // Factory registration
        `uvm_component_utils(AHB_FULL_sequencer_class);

        // Constructor
        function new(string name = "AHB_FULL_sequencer_class" , uvm_component parent = null);
            super.new(name,parent);
        endfunction //new()

    endclass //AHB_FULL_sequencer_class

endpackage //AHB_FULL_sequencer_pkg