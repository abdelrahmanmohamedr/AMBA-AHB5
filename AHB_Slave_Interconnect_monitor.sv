////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_Slave_Interconnect_monitor
////////////////////////////////////////////////////////////////////////////////

package AHB_Slave_Interconnect_monitor_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import AHB_Slave_Interconnect_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // AHB TX monitor class extending uvm_monitor
    class AHB_Slave_Interconnect_monitor_class extends uvm_monitor;

        // Factory registration
        `uvm_component_utils(AHB_Slave_Interconnect_monitor_class);

        // Virtual interface for monitoring DUT signals
        virtual AHB_interface monitor_interface;
        // Sequence item to capture monitored values
        AHB_Slave_Interconnect_sequence_item_class monitor_sequence_item;

        // Analysis port to send sequence items to subscribers
        uvm_analysis_port #(AHB_Slave_Interconnect_sequence_item_class) monitor_analysis_port;

        // Constructor
        function new(string name = "AHB_Slave_Interconnect_monitor_class" , uvm_component parent = null);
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
                monitor_sequence_item = AHB_Slave_Interconnect_sequence_item_class::type_id::create("monitor_sequence_item");
                @(negedge monitor_interface.HCLK);
                // Capture interface signals into sequence item

                monitor_sequence_item.slave_req_rdata0 = monitor_interface.slave_req_rdata0;
                monitor_sequence_item.slave_req_rdata1 = monitor_interface.slave_req_rdata1;
                monitor_sequence_item.slave_req_ready0 = monitor_interface.slave_req_ready0;
                monitor_sequence_item.slave_req_ready1 = monitor_interface.slave_req_ready1;
                monitor_sequence_item.HRDATA0 = monitor_interface.HRDATA0;
                monitor_sequence_item.HRDATA0_ref = monitor_interface.HRDATA0_ref;
                monitor_sequence_item.HRDATA1 = monitor_interface.HRDATA1;
                monitor_sequence_item.HRDATA1_ref = monitor_interface.HRDATA1_ref;
                monitor_sequence_item.slave_rsp_wdata0 = monitor_interface.slave_rsp_wdata0;
                monitor_sequence_item.slave_rsp_wdata0_ref = monitor_interface.slave_rsp_wdata0_ref;
                monitor_sequence_item.HRESETn = monitor_interface.HRESETn;
                monitor_sequence_item.HRDATA = monitor_interface.HRDATA;
                monitor_sequence_item.HRDATA_ref = monitor_interface.HRDATA_ref;
                monitor_sequence_item.HREADY = monitor_interface.HREADY;
                monitor_sequence_item.HREADY_ref = monitor_interface.HREADY_ref;
                monitor_sequence_item.HRESP = monitor_interface.HRESP;
                monitor_sequence_item.HRESP_ref = monitor_interface.HRESP_ref;
                monitor_sequence_item.slave_rsp_wdata1 = monitor_interface.slave_rsp_wdata1;
                monitor_sequence_item.slave_rsp_wdata1_ref = monitor_interface.slave_rsp_wdata1_ref;
                monitor_sequence_item.slave_rsp_addr0 = monitor_interface.slave_rsp_addr0;
                monitor_sequence_item.slave_rsp_addr0_ref = monitor_interface.slave_rsp_addr0_ref;
                //monitor_sequence_item.HBURST = monitor_interface.HBURST_enum;
                // monitor_sequence_item.HTRANS = monitor_interface.HTRANS_enum;
                //monitor_sequence_item.HWRITE = monitor_interface.HWRITE_enum;
                monitor_sequence_item.slave_rsp_addr1 = monitor_interface.slave_rsp_addr1;
                monitor_sequence_item.slave_rsp_addr1_ref = monitor_interface.slave_rsp_addr1_ref;
                monitor_sequence_item.slave_rsp_strb0 = monitor_interface.slave_rsp_strb0;
                monitor_sequence_item.slave_rsp_strb0_ref = monitor_interface.slave_rsp_strb0_ref;
                monitor_sequence_item.slave_rsp_strb1 = monitor_interface.slave_rsp_strb1;
                monitor_sequence_item.slave_rsp_strb1_ref = monitor_interface.slave_rsp_strb1_ref;
                monitor_sequence_item.slave_rsp_operation1 = monitor_interface.slave_rsp_operation1;
                monitor_sequence_item.slave_rsp_operation1_ref = monitor_interface.slave_rsp_operation1_ref;
                monitor_sequence_item.slave_rsp_operation0 = monitor_interface.slave_rsp_operation0;
                monitor_sequence_item.slave_rsp_operation0_ref = monitor_interface.slave_rsp_operation0_ref;
                monitor_sequence_item.slave_rsp_enable0 = monitor_interface.slave_rsp_enable0;
                monitor_sequence_item.slave_rsp_enable1 = monitor_interface.slave_rsp_enable1;
                monitor_sequence_item.slave_rsp_enable0_ref = monitor_interface.slave_rsp_enable0_ref;
                monitor_sequence_item.slave_rsp_enable1_ref = monitor_interface.slave_rsp_enable1_ref;
                monitor_sequence_item.HWDATA = monitor_interface.HWDATA;
                monitor_sequence_item.HWSTRB = monitor_interface.HWSTRB;
                monitor_sequence_item.HADDR = monitor_interface.HADDR;
                monitor_sequence_item.HBURST = monitor_interface.HBURST;
                monitor_sequence_item.HSIZE = monitor_interface.HSIZE;
                monitor_sequence_item.HTRANS = monitor_interface.HTRANS;
                monitor_sequence_item.HWRITE = monitor_interface.HWRITE;
                monitor_sequence_item.HREADYOUT0 = monitor_interface.HREADYOUT0;
                monitor_sequence_item.HREADYOUT0_ref = monitor_interface.HREADYOUT0_ref;
                monitor_sequence_item.HREADYOUT1 = monitor_interface.HREADYOUT1;
                monitor_sequence_item.HREADYOUT1_ref = monitor_interface.HREADYOUT1_ref;
                monitor_sequence_item.HRESP0 = monitor_interface.HRESP0;
                monitor_sequence_item.HRESP0_ref = monitor_interface.HRESP0_ref;
                monitor_sequence_item.HRESP1 = monitor_interface.HRESP1;
                monitor_sequence_item.HRESP1_ref = monitor_interface.HRESP1_ref;
                monitor_sequence_item.HSEL0 = monitor_interface.HSEL0;
                monitor_sequence_item.HSEL0_ref = monitor_interface.HSEL0_ref;
                monitor_sequence_item.HSEL1 = monitor_interface.HSEL1;
                monitor_sequence_item.HSEL1_ref = monitor_interface.HSEL1_ref;
                // Write sequence item to analysis port
                monitor_analysis_port.write(monitor_sequence_item);
                // Print sequence item for debug
                // `uvm_info("run_phase",monitor_sequence_item.convert2string(),UVM_MEDIUM);
            end
        endtask //run_phase  
        
    endclass //AHB_Slave_Interconnect_monitor_class extends uvm_monitor

endpackage //AHB_Slave_Interconnect_monitor_pkg