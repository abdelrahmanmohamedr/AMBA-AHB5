////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_Manager_monitor
////////////////////////////////////////////////////////////////////////////////

package AHB_Manager_monitor_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import AHB_Manager_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // AHB TX monitor class extending uvm_monitor
    class AHB_Manager_monitor_class extends uvm_monitor;

        // Factory registration
        `uvm_component_utils(AHB_Manager_monitor_class);

        // Virtual interface for monitoring DUT signals
        virtual AHB_interface monitor_interface;
        // Sequence item to capture monitored values
        AHB_Manager_sequence_item_class monitor_sequence_item;

        // Analysis port to send sequence items to subscribers
        uvm_analysis_port #(AHB_Manager_sequence_item_class) monitor_analysis_port;

        // Constructor
        function new(string name = "AHB_Manager_monitor_class" , uvm_component parent = null);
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
                monitor_sequence_item = AHB_Manager_sequence_item_class::type_id::create("monitor_sequence_item");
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
                monitor_sequence_item.HRDATA = monitor_interface.HRDATA;
                monitor_sequence_item.HREADY = monitor_interface.HREADY;
                monitor_sequence_item.HRESP = monitor_interface.HRESP;
                monitor_sequence_item.core_rsp_rdata = monitor_interface.core_rsp_rdata;
                monitor_sequence_item.core_rsp_rdata_ref = monitor_interface.core_rsp_rdata_ref;
                monitor_sequence_item.core_rsp_addr = monitor_interface.core_rsp_addr;
                monitor_sequence_item.core_rsp_addr_ref = monitor_interface.core_rsp_addr_ref;
                monitor_sequence_item.core_rsp_status = monitor_interface.core_rsp_status;
                monitor_sequence_item.core_rsp_status_ref = monitor_interface.core_rsp_status_ref;
                monitor_sequence_item.core_rsp_ready = monitor_interface.core_rsp_ready;
                monitor_sequence_item.core_rsp_ready_ref = monitor_interface.core_rsp_ready_ref;
                monitor_sequence_item.HWDATA = monitor_interface.HWDATA;
                monitor_sequence_item.HWDATA_ref = monitor_interface.HWDATA_ref;
                monitor_sequence_item.HWSTRB = monitor_interface.HWSTRB;
                monitor_sequence_item.HWSTRB_ref = monitor_interface.HWSTRB_ref;
                monitor_sequence_item.HADDR = monitor_interface.HADDR;
                monitor_sequence_item.HADDR_ref = monitor_interface.HADDR_ref;
                monitor_sequence_item.HBURST = monitor_interface.HBURST;
                monitor_sequence_item.HBURST_ref = monitor_interface.HBURST_ref;
                monitor_sequence_item.HSIZE = monitor_interface.HSIZE;
                monitor_sequence_item.HSIZE_ref = monitor_interface.HSIZE_ref;
                monitor_sequence_item.HTRANS = monitor_interface.HTRANS;
                monitor_sequence_item.HTRANS_ref = monitor_interface.HTRANS_ref;
                monitor_sequence_item.HWRITE = monitor_interface.HWRITE;
                monitor_sequence_item.HWRITE_ref = monitor_interface.HWRITE_ref;

                // Write sequence item to analysis port
                monitor_analysis_port.write(monitor_sequence_item);
            end
        endtask //run_phase  
        
    endclass //AHB_Manager_monitor_class extends uvm_monitor

endpackage //AHB_Manager_monitor_pkg