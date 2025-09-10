`include "uvm_macros.svh"
import uvm_pkg::*

class spi_slave_squence_item extends uvm_sequence_item;


    rand bit rst_n;

    rand bit MOSI;
    rand bit ss_n;
    rand bit tx_valid;
    rand bit [7:0] tx_data;
    // outputs
    rand bit MISO;
    rand bit rx_valid;
    rand bit [9:0] rx_data;

`uvm_object_utils_begin(spi_slave_sequence_item)
`uvm_field_utils_int(rst_n)

`uvm_field_utils_int(MOSI)
`uvm_field_utils_int(ss_n)
`uvm_field_utils_int(tx_valid)
`uvm_field_utils_int(tx_data)

`uvm_field_utils_int(MISO)
`uvm_field_utils_int(rx_valid)
`uvm_field_utils_int(rx_data)
`uvm_object_utils_end


    function new(string path = "spi_slave_sequence_item");
    super.new(path);
    endfunction



endclass