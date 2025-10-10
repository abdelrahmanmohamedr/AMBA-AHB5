////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_Slave
////////////////////////////////////////////////////////////////////////////////

// AHB Slave module: processes transactions from the AHB bus, handles errors,
// and generates appropriate response signals.
module AHB_Slave_golden_reference #(
    parameter DATA_WIDTH = 32,                      // Data bus width
    parameter STRB_WIDTH = DATA_WIDTH/8,            // Number of byte strobe signals
    parameter ADDR_WIDTH = 32,                      // Address bus width
    parameter HBURST_WIDTH = 3                      // Burst type width
) (
    input [DATA_WIDTH-1:0] HWDATA,
    input [DATA_WIDTH-1:0] slave_req_rdata,
    input [STRB_WIDTH-1:0] HWSTRB,
    input [ADDR_WIDTH-1:0] HADDR,
    input [HBURST_WIDTH-1:0] HBURST,
    input [2:0] HSIZE,
    input [1:0] HTRANS,
    input slave_req_ready,
    input HWRITE,
    input HSELx,
    input HREADY,
    input HCLK,
    input HRESETn,
    output logic [DATA_WIDTH-1:0] HRDATA,
    output logic [ADDR_WIDTH-1:0] slave_rsp_addr,
    output logic [DATA_WIDTH-1:0] slave_rsp_wdata,
    output logic [STRB_WIDTH-1:0] slave_rsp_strb,
    output logic HREADYOUT,
    output logic HRESP,
    output logic slave_rsp_operation,
    output logic slave_rsp_enable
);

logic error_flag_frst;         // error flag for invalid transfer size
logic error_flag_second;         // error flag for invalid transfer size

// Process transactions, handle errors, and update response signals.
always @(posedge HCLK or negedge HRESETn) begin
    if (!HRESETn) begin
        error_flag_frst <= 0;
        error_flag_second <= 0;
    end else if (error_flag_frst) begin
        error_flag_frst <= 0;
        error_flag_second <= 1;
    end else if ((8 << HSIZE) > DATA_WIDTH) begin
        error_flag_frst <= 1;
        error_flag_second <= 0;
    end else begin
        error_flag_frst <= 0;
        error_flag_second <= 0;
    end
end

always @(posedge HCLK or negedge HRESETn) begin
    if (!HRESETn) begin
        // Reset the response outputs to default values.
        slave_rsp_addr = '0;
        slave_rsp_strb = '0;
        slave_rsp_operation = '0;
    end else if (HREADY && !HRESP) begin
        if (HSELx && HTRANS != 2'b00 && HTRANS != 2'b01) begin
            slave_rsp_addr = HADDR;
            slave_rsp_strb = HWSTRB;
            slave_rsp_operation = HWRITE;
            slave_rsp_enable = 1'b1;
        end else begin
            slave_rsp_enable = 1'b0;
        end   
    end else begin
        slave_rsp_enable = 1'b0;
    end
end

always @(*) begin
    if (!HRESETn) begin
        HRESP = '0;
        HREADYOUT = 1'b1;
    end else
    // Check for active transaction or error condition.
    if (error_flag_second) begin
            HREADYOUT = 1'b1; // Signal ready after error recovery
            HRESP = 1'b1;     // Clear error response
        end else if (error_flag_frst) begin
            HRESP = 1'b1;     // Set error response
            HREADYOUT = 1'b0; // Not ready due to error
            HRDATA = 'b0;
    end else begin
        // Valid transaction: update response signals with current transaction info.
        HRESP = 0; // OKAY response
        if (slave_req_ready) begin
            HREADYOUT = 1'b1;
        end else begin
            HREADYOUT = 1'b0;
        end
    end
end

always @(*) begin
    if (!HRESETn || !HREADY) begin
        HRDATA = 0;
    end else if (!HWRITE && slave_req_ready && HREADY) begin
        HRDATA = slave_req_rdata;
    end
end

// Generate block to pack write data from HWDATA into slave_rsp_wdata
genvar i;
generate
    for (i = 0; i < STRB_WIDTH; i++) begin
        assign slave_rsp_wdata[i*8 +: 8] = (!HRESETn || !HSELx)? 0 : 
             (HWSTRB[i] && slave_rsp_operation)? HWDATA[i*8 +: 8] : 0; 
    end
endgenerate
endmodule