////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_FULL_sequence
////////////////////////////////////////////////////////////////////////////////

package AHB_FULL_sequence_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import AHB_FULL_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // AHB_FULL TX main sequence class extending uvm_sequence
    class AHB_FULL_sequence_class extends uvm_sequence #(AHB_FULL_sequence_item_class);

        // Factory registration
        `uvm_object_utils(AHB_FULL_sequence_class);

        // Sequence item declaration
        AHB_FULL_sequence_item_class MAIN_sequence_sequence_item;

        // Constructor
        function new(string name = "AHB_FULL_sequence_class");
            super.new(name);
        endfunction //new()

        // Body task
        task body;
            repeat(100000) begin
                MAIN_sequence_sequence_item = AHB_FULL_sequence_item_class::type_id::create("MAIN_sequence_sequence_item");

                start_item(MAIN_sequence_sequence_item);
                assert (MAIN_sequence_sequence_item.randomize()); 
                finish_item(MAIN_sequence_sequence_item);
            end
             
        endtask //body()

    endclass //AHB_FULL_sequence_class extends uvm_sequence

endpackage //AHB_FULL_sequence_pkg



