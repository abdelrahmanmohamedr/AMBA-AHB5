////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_Slave_Interconnect_coverage
////////////////////////////////////////////////////////////////////////////////

package AHB_Slave_Interconnect_coverage_pkg;

    // Import UVM and related packages
    import uvm_pkg::*;
    import AHB_Slave_Interconnect_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // UART full coverage class extending uvm_component
    class AHB_Slave_Interconnect_coverage_class extends uvm_component;

        // Factory registration
        `uvm_component_utils(AHB_Slave_Interconnect_coverage_class);

        // Sequence item and analysis port declarations
        AHB_Slave_Interconnect_sequence_item_class coverage_sequence_item;
        uvm_analysis_export #(AHB_Slave_Interconnect_sequence_item_class) coverage_analysis_export;
        uvm_tlm_analysis_fifo #(AHB_Slave_Interconnect_sequence_item_class) coverage_analysis_fifo;

        // Coverage group instances
        // AHB_bus covergroup
        covergroup AHB_bus;
            HWSTRB:   coverpoint coverage_sequence_item.HWSTRB;
            HBURST:   coverpoint coverage_sequence_item.HBURST {ignore_bins not_supported = {1};}
            HSIZE:   coverpoint coverage_sequence_item.HSIZE {bins size = {[0:2]};}
            HTRANS:   coverpoint coverage_sequence_item.HTRANS;
            HSEL0:   coverpoint coverage_sequence_item.HSEL0;
            HSEL1:   coverpoint coverage_sequence_item.HSEL1;
            HWRITE:   coverpoint coverage_sequence_item.HWRITE;
            HREADY:   coverpoint coverage_sequence_item.HRESETn;
            HRESETn:   coverpoint coverage_sequence_item.HWRITE;
            HREADYOUT0:   coverpoint coverage_sequence_item.HREADYOUT0;
            HREADYOUT1:   coverpoint coverage_sequence_item.HREADYOUT1;
            HREADYOUT:   coverpoint coverage_sequence_item.HREADY;
        endgroup

        // slave_signals covergroup
        covergroup slave_signals;
            slave_req_ready0:   coverpoint coverage_sequence_item.slave_req_ready0;
            slave_req_ready1:   coverpoint coverage_sequence_item.slave_req_ready1;
            slave_rsp_strb0:   coverpoint coverage_sequence_item.slave_rsp_strb0;
            slave_rsp_strb1:   coverpoint coverage_sequence_item.slave_rsp_strb1;
            slave_rsp_operation0:   coverpoint coverage_sequence_item.slave_rsp_operation0;
            slave_rsp_operation1:   coverpoint coverage_sequence_item.slave_rsp_operation1;
            slave_rsp_enable0:   coverpoint coverage_sequence_item.slave_rsp_enable0;
            slave_rsp_enable1:   coverpoint coverage_sequence_item.slave_rsp_enable1;
        endgroup

        // Constructor
        function new(string name = "AHB_Slave_Interconnect_coverage_class", uvm_component parent = null);
            super.new(name, parent);
            AHB_bus = new();
            slave_signals = new();
        endfunction //new()

        // Build phase: create sequence items, analysis ports, and fifos
        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            coverage_sequence_item = AHB_Slave_Interconnect_sequence_item_class::type_id::create("coverage_sequence_item", this);
            coverage_analysis_export = new("coverage_analysis_export", this);
            coverage_analysis_fifo = new("coverage_analysis_fifo", this);
        endfunction //build_phase()

        // Connect phase: connect analysis exports to fifos
        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            coverage_analysis_export.connect(coverage_analysis_fifo.analysis_export);
        endfunction //connect_phase()

        // Run phase: sample covergroups on new sequence items
        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            forever begin
                coverage_analysis_fifo.get(coverage_sequence_item);
                AHB_bus.sample();
                slave_signals.sample();
            end
        endtask //run_phase()

    endclass //AHB_Slave_Interconnect_coverage_class

endpackage //AHB_Slave_Interconnect_coverage_pkg