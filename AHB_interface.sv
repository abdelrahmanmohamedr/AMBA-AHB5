//import AHB_Slave_Interconnect_sequence_item_pkg::*;

interface AHB_interface(HCLK);

parameter DATA_WIDTH = 32;
parameter STRB_WIDTH = DATA_WIDTH/8;
parameter ADDR_WIDTH = 32;
parameter HBURST_WIDTH = 3;

input HCLK;

    logic [DATA_WIDTH-1:0] HRDATA;
    logic [DATA_WIDTH-1:0] HRDATA_ref;
    logic [DATA_WIDTH-1:0] HRDATA0;
    logic [DATA_WIDTH-1:0] HRDATA0_ref;
    logic [DATA_WIDTH-1:0] HRDATA1;
    logic [DATA_WIDTH-1:0] HRDATA1_ref;
    logic [DATA_WIDTH-1:0] HWDATA;
    logic [DATA_WIDTH-1:0] HWDATA_ref;
    logic [DATA_WIDTH-1:0] core_req_wdata;
    logic [DATA_WIDTH-1:0] slave_rsp_wdata0;
    logic [DATA_WIDTH-1:0] slave_rsp_wdata0_ref;
    logic [DATA_WIDTH-1:0] slave_rsp_wdata1;
    logic [DATA_WIDTH-1:0] slave_rsp_wdata1_ref;
    logic [DATA_WIDTH-1:0] core_rsp_rdata;
    logic [DATA_WIDTH-1:0] core_rsp_rdata_ref;
    logic [DATA_WIDTH-1:0] slave_req_rdata0;
    logic [DATA_WIDTH-1:0] slave_req_rdata0_ref;
    logic [DATA_WIDTH-1:0] slave_req_rdata1;
    logic [DATA_WIDTH-1:0] slave_req_rdata1_ref;
    logic [ADDR_WIDTH-1:0] core_req_addr;
    logic [ADDR_WIDTH-1:0] slave_rsp_addr0;
    logic [ADDR_WIDTH-1:0] slave_rsp_addr0_ref;
    logic [ADDR_WIDTH-1:0] slave_rsp_addr1;
    logic [ADDR_WIDTH-1:0] slave_rsp_addr1_ref;
    logic [ADDR_WIDTH-1:0] HADDR;
    logic [ADDR_WIDTH-1:0] HADDR_ref;
    logic [ADDR_WIDTH-1:0] core_rsp_addr;
    logic [ADDR_WIDTH-1:0] core_rsp_addr_ref;
    logic [STRB_WIDTH-1:0] HWSTRB;
    logic [STRB_WIDTH-1:0] HWSTRB_ref;
    logic [STRB_WIDTH-1:0] core_req_strb;
    logic [STRB_WIDTH-1:0] slave_rsp_strb0;
    logic [STRB_WIDTH-1:0] slave_rsp_strb0_ref;
    logic [STRB_WIDTH-1:0] slave_rsp_strb1;
    logic [STRB_WIDTH-1:0] slave_rsp_strb1_ref;
    logic [HBURST_WIDTH-1:0] HBURST;
    logic [HBURST_WIDTH-1:0] HBURST_ref;
    logic [6:0] core_req_opcode;
    logic [4:0] core_req_burst;
    logic [2:0] core_req_size;
    logic [2:0] HSIZE;
    logic [2:0] HSIZE_ref;
    logic [1:0] HTRANS;
    logic [1:0] HTRANS_ref;
    logic core_req_ready;
    logic slave_req_ready0;
    logic slave_req_ready0_ref;
    logic slave_req_ready1;
    logic slave_req_ready1_ref;
    logic slave_rsp_operation0;
    logic slave_rsp_operation0_ref;
    logic slave_rsp_operation1;
    logic slave_rsp_operation1_ref;
    logic HRESETn;
    logic HREADY;
    logic HREADY_ref;
    logic HRESP;
    logic HRESP_ref;
    logic HRESP0;
    logic HRESP0_ref;
    logic HRESP1;
    logic HRESP1_ref;
    logic HWRITE;
    logic HWRITE_ref;
    logic HREADYOUT0;
    logic HREADYOUT0_ref;
    logic HREADYOUT1;
    logic HREADYOUT1_ref;
    logic HSEL0;
    logic HSEL0_ref;
    logic HSEL1;
    logic HSEL1_ref;
    logic core_rsp_status;
    logic core_rsp_status_ref;
    logic core_rsp_ready;
    logic core_rsp_ready_ref;
    logic slave_rsp_enable0;
    logic slave_rsp_enable0_ref;
    logic slave_rsp_enable1;
    logic slave_rsp_enable1_ref;
    //BRUST_OPERATION HBURST_enum;
    //transaction HTRANS_enum;
    //OPERATION HWRITE_enum;

    //assign HTRANS_enum = transaction'(HTRANS);
    //assign HWRITE_enum = OPERATION'(HWRITE);
    //assign HBURST_enum = BRUST_OPERATION'(HBURST);

    modport DUT_MANAGER (
        input HCLK,
        input HRDATA,
        input core_req_addr,
        input core_req_wdata,
        input core_req_strb,
        input core_req_opcode,
        input core_req_burst,
        input core_req_size,
        input core_req_ready,
        input HRESETn,
        input HREADY,
        input HRESP,
        output core_rsp_addr,
        output core_rsp_rdata,
        output core_rsp_status,
        output core_rsp_ready,
        output HWDATA,
        output HWSTRB,
        output HADDR,
        output HBURST,
        output HSIZE,
        output HTRANS,
        output HWRITE
    );

    modport DUT_INTERCONNECT (
        input HADDR,
        input HRDATA0,
        input HRDATA1,
        input HCLK,
        input HRESETn,
        input HREADYOUT0,
        input HREADYOUT1,
        input HRESP0,
        input HRESP1,
        output HRDATA,
        output HREADY,
        output HRESP,
        output HSEL0,
        output HSEL1
    );

    modport DUT_WRAPPER (
        input core_req_addr,
        input core_req_wdata,
        input core_req_strb,
        input core_req_opcode,
        input core_req_burst,
        input core_req_size,
        input core_req_ready,
        input slave_req_rdata0,
        input slave_req_ready0,
        input slave_req_rdata1,
        input slave_req_ready1,
        input HRESETn,
        input HCLK,
        output core_rsp_addr,
        output core_rsp_rdata,
        output core_rsp_status,
        output core_rsp_ready,
        output slave_rsp_addr0,
        output slave_rsp_wdata0,
        output slave_rsp_strb0,
        output slave_rsp_operation0,
        output slave_rsp_addr1,
        output slave_rsp_wdata1,
        output slave_rsp_strb1,
        output slave_rsp_operation1,
        output slave_rsp_enable0,
        output slave_rsp_enable1
    );
    
endinterface //AHB_interface