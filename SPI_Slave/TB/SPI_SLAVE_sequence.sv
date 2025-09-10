`include "uvm_macros.svh"
import uvm_pkg::*

class spi_slave_sequence extends uvm_sequence#(spi_slave_sequence_item);
`uvm_object_utils(SPI_SLAVE_sequence)

spi_slave_sequence_item tr;


function new(string path = "SPI_SLAVE_sequence");
    super.new(path);
endfunction


task body();
tr = spi_slave_sequence_item::type_id::create("tr");
repeat(10) begin
    start_item(tr);
    assert(tr.randomize) else `uvm_info("SEQ","Randomize Failed",UVM_NONE)
    finish_item(tr);
end
endtask


endclass