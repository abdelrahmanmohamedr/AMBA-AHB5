////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_Manager_scoreboard_pkg
////////////////////////////////////////////////////////////////////////////////

package AHB_Manager_scoreboard_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import AHB_Manager_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // AHB full scoreboard class extending uvm_scoreboard
    class AHB_Manager_scoreboard_class extends uvm_scoreboard;

        // Factory registration
        `uvm_component_utils(AHB_Manager_scoreboard_class);

        // Sequence item and analysis port declarations
        AHB_Manager_sequence_item_class scoreboard_sequence_item;
        uvm_analysis_export #(AHB_Manager_sequence_item_class) scoreboard_analysis_export;
        uvm_tlm_analysis_fifo #(AHB_Manager_sequence_item_class) scoreboard_analysis_fifo;

        int correct_case = 0;
        int wrong_case = 0;

        // Constructor
        function new(string name = "AHB_Manager_scoreboard_class" , uvm_component parent = null);
            super.new(name,parent);
        endfunction //new()

        // Build phase
        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            scoreboard_analysis_export = new("scoreboard_analysis_export" , this);
            scoreboard_analysis_fifo = new("scoreboard_analysis_fifo" , this);
        endfunction //build_phase()

        // Connect phase
        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            scoreboard_analysis_export.connect(scoreboard_analysis_fifo.analysis_export);
        endfunction //connect_phase()

        // Run phase
        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            forever begin
                `uvm_info("SB","==> Entered scoreboard run_phase", UVM_LOW);
                scoreboard_analysis_fifo.get(scoreboard_sequence_item);

                if ((scoreboard_sequence_item.core_rsp_addr === scoreboard_sequence_item.core_rsp_addr_ref) && (scoreboard_sequence_item.HADDR === scoreboard_sequence_item.HADDR_ref) 
                && (scoreboard_sequence_item.core_rsp_rdata === scoreboard_sequence_item.core_rsp_rdata_ref) && (scoreboard_sequence_item.HWDATA === scoreboard_sequence_item.HWDATA_ref) 
                && (scoreboard_sequence_item.HWSTRB === scoreboard_sequence_item.HWSTRB_ref) && (scoreboard_sequence_item.HBURST === scoreboard_sequence_item.HBURST_ref) 
                && (scoreboard_sequence_item.HSIZE === scoreboard_sequence_item.HSIZE_ref) && (scoreboard_sequence_item.HTRANS === scoreboard_sequence_item.HTRANS_ref) 
                && (scoreboard_sequence_item.core_rsp_status === scoreboard_sequence_item.core_rsp_status_ref) 
                && (scoreboard_sequence_item.core_rsp_ready === scoreboard_sequence_item.core_rsp_ready_ref) && (scoreboard_sequence_item.HWRITE === scoreboard_sequence_item.HWRITE_ref)) begin                    
                    correct_case++;
                    `uvm_info("run_phase",$sformatf("correct case = %0d , wrong case = %0d , time = %0d",correct_case,wrong_case,$time),UVM_MEDIUM);
                end else begin
                    wrong_case++;
                    `uvm_error("run_phase",$sformatf("correct case = %0d , wrong case = %0d , time = %0d , %0s , core_rsp_addr = %0h , HADDR = %0h ,core_rsp_rdata = %0h ,HWDATA = %0h ,HWSTRB = %0b ,HBURST = %0b
                    ,HSIZE = %0b, HTRANS = %0b, core_rsp_status = %0b, core_rsp_ready = %0b,
                    HWRITE = %0b, core_rsp_addr_ref = %0h , HADDR_ref = %0h ,core_rsp_rdata_ref = %0h ,HWDATA_ref = %0h ,HWSTRB_ref = %0b ,HBURST_ref = %0b
                    ,HSIZE_ref = %0b, HTRANS_ref = %0b, core_rsp_status_ref = %0b, core_rsp_ready_ref = %0b,
                    HWRITE_ref = %0b",
                    correct_case,wrong_case,$time,scoreboard_sequence_item.convert2string(), scoreboard_sequence_item.core_rsp_addr,scoreboard_sequence_item.HADDR,scoreboard_sequence_item.core_rsp_rdata,
                    scoreboard_sequence_item.HWDATA,scoreboard_sequence_item.HWSTRB,scoreboard_sequence_item.HBURST,
                    scoreboard_sequence_item.HSIZE,scoreboard_sequence_item.HTRANS,
                    scoreboard_sequence_item.core_rsp_status,scoreboard_sequence_item.core_rsp_ready,scoreboard_sequence_item.HWRITE, scoreboard_sequence_item.core_rsp_addr_ref,scoreboard_sequence_item.HADDR_ref,scoreboard_sequence_item.core_rsp_rdata_ref,
                    scoreboard_sequence_item.HWDATA_ref,scoreboard_sequence_item.HWSTRB_ref,scoreboard_sequence_item.HBURST_ref,
                    scoreboard_sequence_item.HSIZE_ref,scoreboard_sequence_item.HTRANS_ref,
                    scoreboard_sequence_item.core_rsp_status_ref,scoreboard_sequence_item.core_rsp_ready_ref,scoreboard_sequence_item.HWRITE_ref));
                end
            end
            
        endtask //run_phase()

        // Report phase
        function void report_phase (uvm_phase phase);
            super.report_phase(phase);
            `uvm_info("report_phase",$sformatf("correct case = %0d , wrong case = %0d",correct_case,wrong_case),UVM_MEDIUM);
        endfunction 

    endclass //AHB_Manager_scoreboard_class

endpackage //AHB_Manager_scoreboard_pkg