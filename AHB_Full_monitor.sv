////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_FULL_monitor
////////////////////////////////////////////////////////////////////////////////

package AHB_FULL_monitor_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import AHB_FULL_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // AHB_FULL TX monitor class extending uvm_monitor
    class AHB_FULL_monitor_class extends uvm_monitor;

        // Factory registration
        `uvm_component_utils(AHB_FULL_monitor_class);

        // Virtual interface for monitoring DUT signals
        virtual AHB_interface monitor_interface;
        // Sequence item to capture monitored values
        AHB_FULL_sequence_item_class monitor_sequence_item;

        // Analysis port to send sequence items to subscribers
        uvm_analysis_port #(AHB_FULL_sequence_item_class) monitor_analysis_port;

        // Constructor
        function new(string name = "AHB_FULL_monitor_class" , uvm_component parent = null);
            super.new(name,parent);
        endfunction //new()

        // Build phase: create analysis port
        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            monitor_analysis_port = new("monitor_analysis_port" , this);
        endfunction

        // Run phase: sample interface signals and send sequence items
        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            forever begin
                monitor_sequence_item = AHB_FULL_sequence_item_class::type_id::create("monitor_sequence_item");
                @(negedge monitor_interface.HCLK);
                // Capture interface signals into sequence item

                monitor_sequence_item.core_req_addr = monitor_interface.core_req_addr;
                monitor_sequence_item.core_req_wdata = monitor_interface.core_req_wdata;
                monitor_sequence_item.core_req_opcode = monitor_interface.core_req_opcode;
                monitor_sequence_item.core_req_burst = monitor_interface.core_req_burst;
                monitor_sequence_item.core_req_size = monitor_interface.core_req_size;
                monitor_sequence_item.core_req_ready = monitor_interface.core_req_ready;
                monitor_sequence_item.core_req_strb = monitor_interface.core_req_strb;
                monitor_sequence_item.HRESETn = monitor_interface.HRESETn;
                monitor_sequence_item.slave_req_ready0 = monitor_interface.slave_req_ready0;
                monitor_sequence_item.slave_req_rdata0 = monitor_interface.slave_req_rdata0;
                monitor_sequence_item.slave_rsp_addr0 = monitor_interface.slave_rsp_addr0;
                monitor_sequence_item.slave_rsp_addr0_ref = monitor_interface.slave_rsp_addr0_ref;
                monitor_sequence_item.slave_req_ready1 = monitor_interface.slave_req_ready1;
                monitor_sequence_item.slave_req_rdata1 = monitor_interface.slave_req_rdata1;
                monitor_sequence_item.slave_rsp_addr1 = monitor_interface.slave_rsp_addr1;
                monitor_sequence_item.slave_rsp_addr1_ref = monitor_interface.slave_rsp_addr1_ref;
                monitor_sequence_item.core_rsp_rdata = monitor_interface.core_rsp_rdata;
                monitor_sequence_item.core_rsp_rdata_ref = monitor_interface.core_rsp_rdata_ref;
                monitor_sequence_item.slave_rsp_wdata0 = monitor_interface.slave_rsp_wdata0;
                monitor_sequence_item.slave_rsp_wdata0_ref = monitor_interface.slave_rsp_wdata0_ref;
                monitor_sequence_item.slave_rsp_wdata1 = monitor_interface.slave_rsp_wdata1;
                monitor_sequence_item.slave_rsp_wdata1_ref = monitor_interface.slave_rsp_wdata1_ref;
                monitor_sequence_item.slave_rsp_strb0 = monitor_interface.slave_rsp_strb0;
                monitor_sequence_item.slave_rsp_strb0_ref = monitor_interface.slave_rsp_strb0_ref;
                monitor_sequence_item.slave_rsp_strb1 = monitor_interface.slave_rsp_strb1;
                monitor_sequence_item.slave_rsp_strb1_ref = monitor_interface.slave_rsp_strb1_ref;
                monitor_sequence_item.core_rsp_addr = monitor_interface.core_rsp_addr;
                monitor_sequence_item.core_rsp_addr_ref = monitor_interface.core_rsp_addr_ref;
                monitor_sequence_item.slave_rsp_operation0 = monitor_interface.slave_rsp_operation0;
                monitor_sequence_item.slave_rsp_operation0_ref = monitor_interface.slave_rsp_operation0_ref;
                monitor_sequence_item.slave_rsp_operation1 = monitor_interface.slave_rsp_operation1;
                monitor_sequence_item.slave_rsp_operation1_ref = monitor_interface.slave_rsp_operation1_ref;
                monitor_sequence_item.core_rsp_status = monitor_interface.core_rsp_status;
                monitor_sequence_item.core_rsp_status_ref = monitor_interface.core_rsp_status_ref;
                monitor_sequence_item.core_rsp_ready = monitor_interface.core_rsp_ready;
                monitor_sequence_item.core_rsp_ready_ref = monitor_interface.core_rsp_ready_ref;
                monitor_sequence_item.HRESP = monitor_interface.HRESP;
                monitor_sequence_item.HRESP_ref = monitor_interface.HRESP_ref;
                // #0;
                
                // Write sequence item to analysis port
                monitor_analysis_port.write(monitor_sequence_item);
                // #0;
            end
        endtask //run_phase  
        
    endclass //AHB_FULL_monitor_class extends uvm_monitor

endpackage //AHB_FULL_monitor_pkg