////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_Slave_Interconnect_sequence_item
////////////////////////////////////////////////////////////////////////////////

package AHB_Slave_Interconnect_sequence_item_pkg;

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
    class AHB_Slave_Interconnect_sequence_item_class extends uvm_sequence_item;

        // Factory registration
        `uvm_object_utils(AHB_Slave_Interconnect_sequence_item_class);

        // Transaction fields
        rand logic [ADDR_WIDTH-1:0] HADDR;
        rand logic [DATA_WIDTH-1:0] HWDATA;
        rand logic [DATA_WIDTH-1:0] slave_req_rdata0;
        rand logic [DATA_WIDTH-1:0] slave_req_rdata1;
        rand logic [STRB_WIDTH-1:0] HWSTRB;
        rand logic [HBURST_WIDTH-1:0] HBURST;
        rand logic [2:0] HSIZE;
        rand logic [1:0] HTRANS;
        rand logic slave_req_ready0;
        rand logic slave_req_ready1;
        rand logic HRESETn;
        rand logic HWRITE;

        logic [DATA_WIDTH-1:0] HRDATA;
        logic [DATA_WIDTH-1:0] HRDATA0;
        logic [DATA_WIDTH-1:0] HRDATA1;
        logic [DATA_WIDTH-1:0] slave_rsp_wdata0;
        logic [DATA_WIDTH-1:0] slave_rsp_wdata1;
        logic [ADDR_WIDTH-1:0] slave_rsp_addr0;
        logic [ADDR_WIDTH-1:0] slave_rsp_addr1;
        logic [STRB_WIDTH-1:0] slave_rsp_strb0;
        logic [STRB_WIDTH-1:0] slave_rsp_strb1;
        logic HREADY;
        logic HREADYOUT0;
        logic HREADYOUT1;
        logic HRESP;
        logic HRESP0;
        logic HRESP1;
        logic HSEL0;
        logic HSEL1;
        logic slave_rsp_enable0;
        logic slave_rsp_enable1;
        logic slave_rsp_operation0;
        logic slave_rsp_operation1;

        logic [DATA_WIDTH-1:0] HRDATA_ref;
        logic [DATA_WIDTH-1:0] HRDATA0_ref;
        logic [DATA_WIDTH-1:0] HRDATA1_ref;
        logic [DATA_WIDTH-1:0] slave_rsp_wdata0_ref;
        logic [DATA_WIDTH-1:0] slave_rsp_wdata1_ref;
        logic [ADDR_WIDTH-1:0] slave_rsp_addr0_ref;
        logic [ADDR_WIDTH-1:0] slave_rsp_addr1_ref;
        logic [STRB_WIDTH-1:0] slave_rsp_strb0_ref;
        logic [STRB_WIDTH-1:0] slave_rsp_strb1_ref;
        logic HREADY_ref;
        logic HREADYOUT0_ref;
        logic HREADYOUT1_ref;
        logic HRESP_ref;
        logic HRESP0_ref;
        logic HRESP1_ref;
        logic HSEL0_ref;
        logic HSEL1_ref;
        logic slave_rsp_operation0_ref;
        logic slave_rsp_operation1_ref;
        logic slave_rsp_enable0_ref;
        logic slave_rsp_enable1_ref;

        // Constructor
        function new(string name = "AHB_Slave_Interconnect_sequence_item_class");
            super.new(name);
        endfunction //new()

        // Convert object to string for reporting/debug
        function string convert2string();
            return $sformatf("%s HADDR = 0h%0h, HWDATA = 0b%0h, slave_req_rdata0 = 0h%0h, slave_req_rdata1 = 0h%0h, \
            HWSTRB = 0b%0b, HBURST = 0b%0b, HSIZE = 0b%0b, HTRANS = 0b%0b, slave_req_ready0 = 0b%0h, slave_req_ready1 = 0b%0h, HRESETn = 0b%0b, 
            , HWRITE = 0b%0b"
            ,super.convert2string(),HADDR, HWDATA, slave_req_rdata0, slave_req_rdata1, HWSTRB, HBURST, HSIZE, HTRANS, slave_req_ready0, slave_req_ready1, HRESETn, HWRITE);
        endfunction //convert2string function

        // Main constraint: reset is mostly 0, write/read enables mostly 1
        constraint c {
            HRESETn dist {0:/5 , 1:/95};
            slave_req_ready0 dist {0:/5 , 1:/95};
            slave_req_ready1 dist {0:/5 , 1:/95};
            HBURST != 1;
            HSIZE inside {[0:2]};
            HADDR inside {'h1000, 'h2000};
        }
        
    endclass //AHB_Slave_Interconnect_sequence_item_class extends uvm_sequence_item

endpackage //AHB_Slave_Interconnect_sequence_item_pkg
