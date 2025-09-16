////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_FULL_sequence_item
////////////////////////////////////////////////////////////////////////////////

package AHB_FULL_sequence_item_pkg;

    // Import UVM and related packages
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    parameter DATA_WIDTH = 32;
    parameter STRB_WIDTH = DATA_WIDTH/8;
    parameter ADDR_WIDTH = 32;
    parameter HBURST_WIDTH = 3;
    parameter HPROT_WIDTH = 0;
    parameter HMASTER_WIDTH = 0;
    parameter Exclusive_Transfers = 0;
    parameter Secure_Transfers = 0;

    typedef enum logic [1:0] {IDLE, BUSY, NONSEQ, SEQ} transaction;

    typedef enum logic {READ, WRITE} OPERATION;

    typedef enum logic [HBURST_WIDTH-1:0] {SINGLE, WRAP4 = 2, INCR4, WRAP8, INCR8, WRAP16, INCR16} BRUST_OPERATION;

    // AHB_FULL TX sequence item class extending uvm_sequence_item
    class AHB_FULL_sequence_item_class extends uvm_sequence_item;

        // Factory registration
        `uvm_object_utils(AHB_FULL_sequence_item_class);

        rand logic [ADDR_WIDTH-1:0] core_req_addr;
        rand logic [DATA_WIDTH-1:0] core_req_wdata;
        rand logic [STRB_WIDTH-1:0] core_req_strb;
        rand logic [6:0] core_req_opcode;
        rand logic [4:0] core_req_burst;
        rand logic [2:0] core_req_size;
        rand logic core_req_ready;
        rand logic [DATA_WIDTH-1:0] slave_req_rdata0;
        rand logic [DATA_WIDTH-1:0] slave_req_rdata1;
        rand logic slave_req_ready0;
        rand logic slave_req_ready1;
        rand logic HRESETn;

        logic [ADDR_WIDTH-1:0] core_rsp_addr;
        logic [DATA_WIDTH-1:0] core_rsp_rdata;
        logic core_rsp_status;
        logic core_rsp_ready;
        logic [ADDR_WIDTH-1:0] slave_rsp_addr0;
        logic [DATA_WIDTH-1:0] slave_rsp_wdata0;
        logic [STRB_WIDTH-1:0] slave_rsp_strb0;
        logic slave_rsp_operation0;
        logic [ADDR_WIDTH-1:0] slave_rsp_addr1;
        logic [DATA_WIDTH-1:0] slave_rsp_wdata1;
        logic [STRB_WIDTH-1:0] slave_rsp_strb1;
        logic slave_rsp_operation1;

        logic [ADDR_WIDTH-1:0] core_rsp_addr_ref;
        logic [DATA_WIDTH-1:0] core_rsp_rdata_ref;
        logic core_rsp_status_ref;
        logic core_rsp_ready_ref;
        logic [ADDR_WIDTH-1:0] slave_rsp_addr0_ref;
        logic [DATA_WIDTH-1:0] slave_rsp_wdata0_ref;
        logic [STRB_WIDTH-1:0] slave_rsp_strb0_ref;
        logic slave_rsp_operation0_ref;
        logic [ADDR_WIDTH-1:0] slave_rsp_addr1_ref;
        logic [DATA_WIDTH-1:0] slave_rsp_wdata1_ref;
        logic [STRB_WIDTH-1:0] slave_rsp_strb1_ref;
        logic slave_rsp_operation1_ref;

        // Constructor
        function new(string name = "AHB_FULL_sequence_item_class");
            super.new(name);
        endfunction //new()

        // Convert object to string for reporting/debug
        function string convert2string();
            return $sformatf("%s core_req_addr = 0h%0h, core_req_wdata = 0b%0h, core_req_strb = 0h%0h, core_req_opcode = 0b%0b, core_req_burst = 0b%0b, core_req_size = 0b%0b, core_req_ready = 0b%0b, slave_req_rdata0 = 0b%0h, \
            slave_req_rdata1 = 0b%0h, slave_req_ready0 = 0b%0b, slave_req_ready1 = 0b%0b, HRESETn = 0b%0b"
            ,super.convert2string(),core_req_addr, core_req_wdata, core_req_strb, core_req_opcode, core_req_burst, core_req_size, core_req_ready, slave_req_rdata0, slave_req_rdata1, slave_req_ready0, slave_req_ready1, HRESETn);
        endfunction //convert2string function

        // Main constraint: reset is mostly 0, write/read enables mostly 1
        constraint c {
            HRESETn dist {0:/5 , 1:/95};
            core_req_ready dist {0:/5 , 1:/95};
            slave_req_ready0 dist {0:/5 , 1:/95};
            slave_req_ready1 dist {0:/5 , 1:/95};
            core_req_size dist {0:/30 ,1:/ 30 , 2:/ 30 , 3:/ 10 , 4:/ 10 , 5:/ 10 , 6:/ 10};
            core_req_burst dist {1:/25 ,4:/ 20 , 8:/ 20, 16:/ 20};
            core_req_opcode inside {7'b0000011, 7'b0100011, 7'b0100111, 7'b0000111};
            core_req_addr inside {'h1000, 'h2000};
        }
        
    endclass //AHB_FULL_sequence_item_class extends uvm_sequence_item

endpackage //AHB_FULL_sequence_item_pkg
