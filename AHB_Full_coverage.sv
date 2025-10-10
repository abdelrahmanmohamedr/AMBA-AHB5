////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_FULL_coverage
////////////////////////////////////////////////////////////////////////////////

package AHB_FULL_coverage_pkg;

    // Import UVM and related packages
    import uvm_pkg::*;
    import AHB_FULL_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // UART FULL coverage class extending uvm_component
    class AHB_FULL_coverage_class extends uvm_component;

        // Factory registration
        `uvm_component_utils(AHB_FULL_coverage_class);

        // Sequence item and analysis port declarations
        AHB_FULL_sequence_item_class coverage_sequence_item;
        uvm_analysis_export #(AHB_FULL_sequence_item_class) coverage_analysis_export;
        uvm_tlm_analysis_fifo #(AHB_FULL_sequence_item_class) coverage_analysis_fifo;

        // Coverage group instances
        // core_signals covergroup
        covergroup core_signals;
            core_rsp_status:   coverpoint coverage_sequence_item.core_rsp_status;
            core_rsp_ready:   coverpoint coverage_sequence_item.core_rsp_ready;
            core_req_strb:   coverpoint coverage_sequence_item.core_req_strb;
            core_req_size:   coverpoint coverage_sequence_item.core_req_size {ignore_bins out_of_range = {4,5,6,7};}
            core_req_ready:   coverpoint coverage_sequence_item.core_req_ready;
        endgroup

        // slave_signals covergroup
        covergroup slave_signals;
            slave_req_ready0:   coverpoint coverage_sequence_item.slave_req_ready0;
            slave_req_ready1:   coverpoint coverage_sequence_item.slave_req_ready1;
            slave_rsp_strb0:   coverpoint coverage_sequence_item.slave_rsp_strb0;
            slave_rsp_operation0:   coverpoint coverage_sequence_item.slave_rsp_operation0;
            slave_rsp_strb1:   coverpoint coverage_sequence_item.slave_rsp_strb1;
            slave_rsp_operation1:   coverpoint coverage_sequence_item.slave_rsp_operation1;
        endgroup

        // Constructor
        function new(string name = "AHB_FULL_coverage_class", uvm_component parent = null);
            super.new(name, parent);
            core_signals = new();
            slave_signals = new();
        endfunction //new()

        // Build phase: create sequence items, analysis ports, and fifos
        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            coverage_sequence_item = AHB_FULL_sequence_item_class::type_id::create("coverage_sequence_item", this);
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
                core_signals.sample();
                slave_signals.sample();
            end
        endtask //run_phase()

    endclass //AHB_FULL_coverage_class

endpackage //AHB_FULL_coverage_pkg