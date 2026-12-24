////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_Slave_Interconnect_driver
////////////////////////////////////////////////////////////////////////////////

package AHB_Slave_Interconnect_driver_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import AHB_Slave_Interconnect_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // AHB TX driver class extending uvm_driver
    class AHB_Slave_Interconnect_driver_class extends uvm_driver #(AHB_Slave_Interconnect_sequence_item_class);

        // Factory registration
        `uvm_component_utils(AHB_Slave_Interconnect_driver_class);

        // Sequence item and interface declarations
        AHB_Slave_Interconnect_sequence_item_class driver_sequence_item;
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
            #0;
            driver_interface.HRESETn = 1;
            forever begin
                driver_sequence_item = AHB_Slave_Interconnect_sequence_item_class::type_id::create("driver_sequence_item");
                seq_item_port.get_next_item(driver_sequence_item);

                driver_interface.HADDR = driver_sequence_item.HADDR;
                driver_interface.HWDATA = driver_sequence_item.HWDATA;
                driver_interface.slave_req_rdata0 = driver_sequence_item.slave_req_rdata0;
                driver_interface.slave_req_rdata1 = driver_sequence_item.slave_req_rdata1;
                driver_interface.HWSTRB = driver_sequence_item.HWSTRB;
                driver_interface.HBURST = driver_sequence_item.HBURST;
                driver_interface.HSIZE = driver_sequence_item.HSIZE;
                driver_interface.slave_req_ready0 = driver_sequence_item.slave_req_ready0;
                driver_interface.slave_req_ready1 = driver_sequence_item.slave_req_ready1;
                driver_interface.HRESETn = driver_sequence_item.HRESETn;
                driver_interface.HWRITE = driver_sequence_item.HWRITE;
                driver_interface.HTRANS = driver_sequence_item.HTRANS;
                @(negedge driver_interface.HCLK);
                seq_item_port.item_done();
                // `uvm_info("run_phase",driver_sequence_item.convert2string(),UVM_MEDIUM);
                #0;
            end
        endtask //run_phase
    
    endclass //AHB_Slave_Interconnect_driver_class
    
endpackage //AHB_Slave_Interconnect_driver_pkg