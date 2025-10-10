module Decoder(
    input [31:0]    HADDR,
    input           HCLK,
    input           HRESETn,
    output          HSEL_G,
    output          HSEL_T,
    output logic    HSEL_G_reg,
    output logic    HSEL_T_reg
);

// Address decode logic for slave selection
assign HSEL_G = (!HRESETn)? 0 :(HADDR == 'h1000); 
assign HSEL_T = (!HRESETn)? 0 :(HADDR == 'h2000); 

always @(posedge HCLK or negedge HRESETn) begin
    if (!HRESETn) begin
        HSEL_G_reg <= 0;
        HSEL_T_reg <= 0;
    end else begin
        HSEL_G_reg <= HSEL_G; 
        HSEL_T_reg <= HSEL_T;
    end
end

endmodule