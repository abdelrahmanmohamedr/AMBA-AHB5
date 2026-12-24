////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_FULL_top
////////////////////////////////////////////////////////////////////////////////

import uvm_pkg::*;
import AHB_FULL_test_pkg::*;
`include "uvm_macros.svh";

module AHB_FULL_top ();

bit clk;

initial begin
    clk <= 0;

    forever begin
        #50;
        clk <= !clk;
    end
end

AHB_interface AHB_interface (clk);

AHB_FULL_WRAPPER AHB_FULL_WRAPPER (AHB_interface);

AHB_FULL_WRAPPER_golden_reference AHB_FULL_WRAPPER_golden_reference (AHB_interface);

//bind AHB AHB_assertions AHB_assertions (AHB_interface);

initial begin
    uvm_config_db #(virtual AHB_interface)::set(null,"*","int",AHB_interface);
    run_test("AHB_FULL_test_class");
end


endmodule