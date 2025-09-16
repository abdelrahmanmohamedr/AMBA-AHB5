////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_Slave_Interconnect_scoreboard_pkg
////////////////////////////////////////////////////////////////////////////////

package AHB_Slave_Interconnect_scoreboard_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import AHB_Slave_Interconnect_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // AHB full scoreboard class extending uvm_scoreboard
    class AHB_Slave_Interconnect_scoreboard_class extends uvm_scoreboard;

        // Factory registration
        `uvm_component_utils(AHB_Slave_Interconnect_scoreboard_class);

        // Sequence item and analysis port declarations
        AHB_Slave_Interconnect_sequence_item_class scoreboard_sequence_item;
        uvm_analysis_export #(AHB_Slave_Interconnect_sequence_item_class) scoreboard_analysis_export;
        uvm_tlm_analysis_fifo #(AHB_Slave_Interconnect_sequence_item_class) scoreboard_analysis_fifo;

        int correct_case = 0;
        int wrong_case = 0;

        // Constructor
        function new(string name = "AHB_Slave_Interconnect_scoreboard_class" , uvm_component parent = null);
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

                if ((scoreboard_sequence_item.HRDATA === scoreboard_sequence_item.HRDATA_ref) && (scoreboard_sequence_item.HRDATA0 === scoreboard_sequence_item.HRDATA0_ref) && 
                (scoreboard_sequence_item.HRDATA1 === scoreboard_sequence_item.HRDATA1_ref) /*&& (scoreboard_sequence_item.slave_rsp_wdata0 === scoreboard_sequence_item.slave_rsp_wdata0_ref) && (scoreboard_sequence_item.slave_rsp_wdata1 === scoreboard_sequence_item.slave_rsp_wdata1_ref)*/ && 
                (scoreboard_sequence_item.slave_rsp_addr0 === scoreboard_sequence_item.slave_rsp_addr0_ref) && (scoreboard_sequence_item.slave_rsp_addr1 === scoreboard_sequence_item.slave_rsp_addr1_ref)
                && (scoreboard_sequence_item.HREADY === scoreboard_sequence_item.HREADY_ref) && (scoreboard_sequence_item.HREADYOUT0 === scoreboard_sequence_item.HREADYOUT0_ref)
                && (scoreboard_sequence_item.HREADYOUT1 === scoreboard_sequence_item.HREADYOUT1_ref)
                && (scoreboard_sequence_item.HSEL1 === scoreboard_sequence_item.HSEL1_ref) && (scoreboard_sequence_item.slave_rsp_operation0_ref === scoreboard_sequence_item.slave_rsp_operation0_ref) && (scoreboard_sequence_item.slave_rsp_operation1 === scoreboard_sequence_item.slave_rsp_operation1_ref)) begin
                    correct_case++;
                    `uvm_info("run_phase",$sformatf("correct case = %0d , wrong case = %0d , time = %0d",correct_case,wrong_case,$time),UVM_MEDIUM);
                end else begin
                    wrong_case++;
                    `uvm_error("run_phase",$sformatf("correct case = %0d , wrong case = %0d , time = %0d , %0s , HRDATA_ref = %0b , HRDATA0_ref = %0b ,HRDATA1_ref = %0b ,slave_rsp_wdata0_ref = %0b ,slave_rsp_wdata1_ref = %0b ,slave_rsp_addr0_ref = %0b
                    ,slave_rsp_addr1_ref = %0b, slave_rsp_strb0_ref = %0b, slave_rsp_strb1_ref = %0b, HREADY_ref = %0b, HREADYOUT0_ref = %0b, HREADYOUT1_ref = %0b,
                    HSEL0_ref = %0b, HSEL1_ref = %0b, slave_rsp_operation0_ref = %0b, slave_rsp_operation1_ref = %0b",
                    correct_case,wrong_case,$time,scoreboard_sequence_item.convert2string(), scoreboard_sequence_item.HRDATA_ref,scoreboard_sequence_item.HRDATA0_ref,scoreboard_sequence_item.HRDATA1_ref,
                    scoreboard_sequence_item.slave_rsp_wdata0_ref,scoreboard_sequence_item.slave_rsp_wdata1_ref,scoreboard_sequence_item.slave_rsp_addr0_ref,scoreboard_sequence_item.slave_rsp_addr1_ref,
                    scoreboard_sequence_item.slave_rsp_strb0_ref,scoreboard_sequence_item.slave_rsp_strb1_ref,scoreboard_sequence_item.HREADY_ref,scoreboard_sequence_item.HREADYOUT0_ref,
                    scoreboard_sequence_item.HREADYOUT1_ref,scoreboard_sequence_item.HSEL0_ref,
                    scoreboard_sequence_item.HSEL1_ref,scoreboard_sequence_item.slave_rsp_operation0_ref,scoreboard_sequence_item.slave_rsp_operation1_ref));
                end
            end
            
        endtask //run_phase()

        // Report phase
        function void report_phase (uvm_phase phase);
            super.report_phase(phase);
            `uvm_info("report_phase",$sformatf("correct case = %0d , wrong case = %0d",correct_case,wrong_case),UVM_MEDIUM);
        endfunction 

    endclass //AHB_Slave_Interconnect_scoreboard_class

endpackage //AHB_Slave_Interconnect_scoreboard_pkg