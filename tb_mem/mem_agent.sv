`include "mem_seq_item.sv"
`include "mem_sequence.sv"
`include "mem_driver.sv"
`include "mem_sequencer.sv"
`include "mem_monitor.sv"

class mem_agent extends uvm_agent;
  // register to factory 
  `uvm_component_utils(mem_agent) //factoryregistration
  
  
    
// standard  construcetor 
  function new(string name ,uvm_component parent);
    super.new(name, parent);
  endfunction
   
 
  mem_driver    drv;
  mem_monitor   mon;
  mem_sequencer seqr;
  // create dirver, monitor and sequener  
  // phases    
  ///////////////////// Build phase /////////////////////
  function void  build_phase(uvm_phase phase);
    super.build_phase(phase);
  
   /////// creating the object using factory method 
    drv = mem_driver::type_id::create("drv",this);  
    mon = mem_monitor::type_id::create("mon",this);  
    seqr = mem_sequencer::type_id::create("seqr",this);  

  endfunction

    //////////////////////////////////connect phase//////////////////////
 virtual function void connect_phase (uvm_phase phase);
    //super.connect_phase(phase);
     
    drv.seq_item_port.connect(seqr.seq_item_export);
  
  endfunction

  
endclass