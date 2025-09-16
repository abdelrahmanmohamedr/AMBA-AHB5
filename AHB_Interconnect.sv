////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_Interconnect
////////////////////////////////////////////////////////////////////////////////

// AHB Interconnect module: decodes the address to select the target slave,
// then multiplexes the response signals back to the AHB Manager.
module AHB_Interconnect (AHB_interface.DUT_INTERCONNECT AHB_Interconnect_interface);

parameter DATA_WIDTH = 32;
parameter ADDR_WIDTH = 32;

parameter SLAVE0_BASE_ADDR = 32'h0000_1000;
parameter SLAVE0_ADDR_SIZE = 32'h0000_0400;
parameter SLAVE1_BASE_ADDR = 32'h0000_2000;
parameter SLAVE1_ADDR_SIZE = 32'h0000_0400;

logic previousHSEL0;
logic previousHSEL1;

// Address decoding for slave select signals
assign AHB_Interconnect_interface.HSEL0 = 
    (!AHB_Interconnect_interface.HRESETn)? '0 : 
    (AHB_Interconnect_interface.HADDR >= SLAVE0_BASE_ADDR) && 
    (AHB_Interconnect_interface.HADDR < (SLAVE0_BASE_ADDR + SLAVE0_ADDR_SIZE)) ? 1'b1 : 1'b0;

assign AHB_Interconnect_interface.HSEL1 = 
    (!AHB_Interconnect_interface.HRESETn)? '0 : 
    (AHB_Interconnect_interface.HADDR >= SLAVE1_BASE_ADDR) && 
    (AHB_Interconnect_interface.HADDR < (SLAVE1_BASE_ADDR + SLAVE1_ADDR_SIZE)) ? 1'b1 : 1'b0;

// Store previous slave select values for response multiplexing.
always @(posedge AHB_Interconnect_interface.HCLK) begin
    if (!AHB_Interconnect_interface.HRESETn) begin
        previousHSEL0 <= 0;
        previousHSEL1 <= 0;
    end else begin
        if (AHB_Interconnect_interface.HRESP) begin
            // Retain previous values if there is an error/response.
            previousHSEL0 <= previousHSEL0;
            previousHSEL1 <= previousHSEL1;
        end else begin
            // Update previous select signals with current values.
            previousHSEL0 <= AHB_Interconnect_interface.HSEL0;
            previousHSEL1 <= AHB_Interconnect_interface.HSEL1;
        end
    end
end

// Multiplex the slave responses based on the previously selected slave.
always @(*) begin
    if (!AHB_Interconnect_interface.HRESETn) begin
            AHB_Interconnect_interface.HRDATA = '0;
            AHB_Interconnect_interface.HREADY = '1;
            AHB_Interconnect_interface.HRESP = '0;
    end else begin
        case ({previousHSEL1, previousHSEL0})
            2'b01: begin
                // Select responses from slave 0.
                AHB_Interconnect_interface.HRDATA = AHB_Interconnect_interface.HRDATA0;
                AHB_Interconnect_interface.HREADY = AHB_Interconnect_interface.HREADYOUT0;
                AHB_Interconnect_interface.HRESP = AHB_Interconnect_interface.HRESP0;
            end 
            2'b10: begin
                // Select responses from slave 1.
                AHB_Interconnect_interface.HRDATA = AHB_Interconnect_interface.HRDATA1;
                AHB_Interconnect_interface.HREADY = AHB_Interconnect_interface.HREADYOUT1;
                AHB_Interconnect_interface.HRESP = AHB_Interconnect_interface.HRESP1;
            end
            default: begin
                // Default response when no slave is selected.
                AHB_Interconnect_interface.HRDATA = '0;
                AHB_Interconnect_interface.HREADY = '1;
                AHB_Interconnect_interface.HRESP = '0;
            end
        endcase
    end    
end
endmodule