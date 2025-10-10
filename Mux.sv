module Mux (

    input           HSEL_G,
    input           HSEL_T,

    input [31:0]    HRDATA_G,
    input [31:0]    HRDATA_T,

    input           HREADY_G,
    input           HREADY_T,

    input           HRESP_G,
    input           HRESP_T,   

    output [31:0]   HRDATA,
    output          HREADY,
    output          HRESP            
);

// Mux to select the data the master reads
assign HRDATA = HSEL_G ? HRDATA_G :
                HSEL_T ? HRDATA_T :
                32'h0000_0000;

// Mux to select the READY info that the master needs
assign HREADY = HSEL_G ? HREADY_G :
                HSEL_T ? HREADY_T :
                1'b1;  // default ready

// Mux to select the RESP info that the master needs
assign HRESP  = HSEL_G ? HRESP_G :
                HSEL_T ? HRESP_T :
                1'b0;  // default: OKAY response (HRESP = 0)

endmodule