////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_Manager_driver
////////////////////////////////////////////////////////////////////////////////

package AHB_Manager_driver_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import AHB_Manager_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // AHB TX driver class extending uvm_driver
    class AHB_Manager_driver_class extends uvm_driver #(AHB_Manager_sequence_item_class);

        // Factory registration
        `uvm_component_utils(AHB_Manager_driver_class);

        // Sequence item and interface declarations
        AHB_Manager_sequence_item_class driver_sequence_item;
        virtual AHB_interface driver_interface;

        // Constructor
        function new (string name = "uvm_driver_class" , uvm_component parent = null);
            super.new(name,parent);
        endfunction

        // Build phase
        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
        endfunction //build_phase

        // Run phase: drive interface signals
        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            driver_interface.HRESETn = 0;
            @(negedge driver_interface.HCLK);
            driver_interface.HRESETn = 1;
            @(negedge driver_interface.HCLK);
            forever begin
                driver_sequence_item = AHB_Manager_sequence_item_class::type_id::create("driver_sequence_item");
                seq_item_port.get_next_item(driver_sequence_item);

                driver_interface.core_req_addr = driver_sequence_item.core_req_addr;
                driver_interface.core_req_wdata = driver_sequence_item.core_req_wdata;
                driver_interface.core_req_opcode = driver_sequence_item.core_req_opcode;
                driver_interface.core_req_burst = driver_sequence_item.core_req_burst;
                driver_interface.core_req_size = driver_sequence_item.core_req_size;
                driver_interface.core_req_ready = driver_sequence_item.core_req_ready;
                driver_interface.core_req_strb = driver_sequence_item.core_req_strb;
                driver_interface.HRESETn = driver_sequence_item.HRESETn;
                driver_interface.HREADY = driver_sequence_item.HREADY;
                driver_interface.HRDATA = driver_sequence_item.HRDATA;
                driver_interface.HRESP = driver_sequence_item.HRESP;
                @(negedge driver_interface.HCLK);
                seq_item_port.item_done();
                // `uvm_info("run_phase",driver_sequence_item.convert2string(),UVM_MEDIUM);
                #0;
            end
        endtask //run_phase
    
    endclass //AHB_Manager_driver_class
    
endpackage //AHB_Manager_driver_pkg