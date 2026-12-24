////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_Manager_sequence_item
////////////////////////////////////////////////////////////////////////////////

package AHB_Manager_sequence_item_pkg;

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

    // AHB TX sequence item class extending uvm_sequence_item
    class AHB_Manager_sequence_item_class extends uvm_sequence_item;

        // Factory registration
        `uvm_object_utils(AHB_Manager_sequence_item_class);

        logic HCLK;
        rand logic [ADDR_WIDTH-1:0] core_req_addr;
        rand logic [DATA_WIDTH-1:0] core_req_wdata;
        rand logic [DATA_WIDTH-1:0] HRDATA;
        rand logic [STRB_WIDTH-1:0] core_req_strb;
        rand logic [6:0] core_req_opcode;
        rand logic [4:0] core_req_burst;
        rand logic [2:0] core_req_size;
        rand logic core_req_ready;
        rand logic HREADY;
        rand logic HRESP;
        rand logic HRESETn;

        logic [ADDR_WIDTH-1:0] core_rsp_addr;
        logic [ADDR_WIDTH-1:0] HADDR;
        logic [DATA_WIDTH-1:0] core_rsp_rdata;
        logic [DATA_WIDTH-1:0] HWDATA;
        logic [STRB_WIDTH-1:0] HWSTRB;
        logic [HBURST_WIDTH-1:0] HBURST;
        logic [2:0] HSIZE;
        logic [1:0] HTRANS;
        logic core_rsp_status;
        logic core_rsp_ready;
        logic HWRITE;

        logic [ADDR_WIDTH-1:0] core_rsp_addr_ref;
        logic [ADDR_WIDTH-1:0] HADDR_ref;
        logic [DATA_WIDTH-1:0] core_rsp_rdata_ref;
        logic [DATA_WIDTH-1:0] HWDATA_ref;
        logic [STRB_WIDTH-1:0] HWSTRB_ref;
        logic [HBURST_WIDTH-1:0] HBURST_ref;
        logic [2:0] HSIZE_ref;
        logic [1:0] HTRANS_ref;
        logic core_rsp_status_ref;
        logic core_rsp_ready_ref;
        logic HWRITE_ref;
        

        // Constructor
        function new(string name = "AHB_Manager_sequence_item_class");
            super.new(name);
        endfunction //new()

        // Convert object to string for reporting/debug
        function string convert2string();
            return $sformatf("%s core_req_addr = 0h%0h, core_req_wdata = 0b%0h, HRDATA = 0h%0h, core_req_strb = 0b%0b, core_req_opcode = 0b%0b, core_req_burst = 0b%0b, core_req_size = 0b%0b, \
            core_req_ready = 0b%0b, HREADY = 0b%0b, HRESP = 0b%0b, HRESETn = 0b%0b"
            ,super.convert2string(),core_req_addr, core_req_wdata, HRDATA, core_req_strb, core_req_opcode, core_req_burst, core_req_size, core_req_ready, HREADY, HRESP, HRESETn);
        endfunction //convert2string function

        // Main constraint: reset is mostly 0, write/read enables mostly 1
        constraint c {
            HRESETn dist {0:/1 , 1:/95};
            core_req_ready dist {0:/5 , 1:/95};
            HRESP dist {0:/95 , 1:/5};
            HREADY dist {0:/5 , 1:/95};
            core_req_size inside {[0:2]};
            core_req_burst dist {1:/25 ,4:/ 20 , 8:/ 20, 16:/ 20};
            core_req_opcode inside {7'b0000011, 7'b0100011, 7'b0100111, 7'b0000111};
            core_req_opcode dist {7'b0000011:/2, 7'b0100011:/105, 7'b0100111:/105, 7'b0000111:/105};
            core_req_addr inside {'h1000, 'h2000};
        }
        
    endclass //AHB_Manager_sequence_item_class extends uvm_sequence_item

endpackage //AHB_Manager_sequence_item_pkg
