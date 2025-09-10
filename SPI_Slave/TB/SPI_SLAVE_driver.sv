import uvm_pkg::*
`include "uvm_macros.svh"


class spi_slave_driver extends uvm_driver#(spi_slave_sequence_item);
`uvm_component_utils(spi_slave_driver)

function new(string path = "spi_slave_driver", uvm_component parent = null);
    super.new(path, parent);
endfunction

spi_slave_sequence_item tr;
virtual spi_slave_if dut_if;


virtual function void build_phase(uvm_phase phase);
super.build_phase(phase);

tr = spi_slave_sequence_item::type_id::create("tr");
if(!uvm_config_db#(virtual spi_slave_if)::get(this,"*","dut_if",dut_if)) `uvm_info("DRV","Interface not connected",UVM_NONE);
`uvm_info("DRV","Build Complete",UVM_NONE)

endfunction



virtual task run_phase(uvm_phase phase);
    forever begin
       seq_item_port.get_next_item(tr);
        //drive
       seq_item_port.item_done() ;
    end
endtask


endclass