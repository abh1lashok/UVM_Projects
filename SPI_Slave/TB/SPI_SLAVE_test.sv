class spi_slave_test extends uvm_test;
`uvm_component_utils(spi_slave_test)



function new(string path = "spi_slave_test", uvm_component parent = null);
    super.new(path, parent);
endfunction


spi_slave_env env;
spi_slave_sequence seq;


virtual function void build_phase(uvm_phase phase);
super.build_phase(phase);
    env = spi_slave_env::type_id::create("env",this);
    seq = spi_slave_sequence::type_id::create("seq",this);
endfunction 


task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    seq.start(env.seqr);
    phase.drop_objection(this);  
endtask
endclass