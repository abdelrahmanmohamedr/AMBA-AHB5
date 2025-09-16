////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_Slave_Interconnect_sequence
////////////////////////////////////////////////////////////////////////////////

package AHB_Slave_Interconnect_sequence_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import AHB_Slave_Interconnect_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // AHB TX main sequence class extending uvm_sequence
    class AHB_Slave_Interconnect_sequence_class extends uvm_sequence #(AHB_Slave_Interconnect_sequence_item_class);

        // Factory registration
        `uvm_object_utils(AHB_Slave_Interconnect_sequence_class);

        // Sequence item declaration
        AHB_Slave_Interconnect_sequence_item_class MAIN_sequence_sequence_item;

        // Constructor
        function new(string name = "AHB_Slave_Interconnect_sequence_class");
            super.new(name);
        endfunction //new()

        // Body task
        task body;
            repeat(10000) begin
                MAIN_sequence_sequence_item = AHB_Slave_Interconnect_sequence_item_class::type_id::create("MAIN_sequence_sequence_item");

                start_item(MAIN_sequence_sequence_item);
                assert (MAIN_sequence_sequence_item.randomize()); 
                finish_item(MAIN_sequence_sequence_item);
            end
             
        endtask //body()

    endclass //AHB_Slave_Interconnect_sequence_class extends uvm_sequence

endpackage //AHB_Slave_Interconnect_sequence_pkg



