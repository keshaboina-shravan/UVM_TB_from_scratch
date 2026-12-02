`include "mem_env.sv"
class mem_test extends uvm_test;
  // register to factory 
  `uvm_component_utils(mem_test) //factoryregistratio
  
    
// standard  construcetor 
  function new(string name ,uvm_component parent);
    super.new(name, parent);
  endfunction
  
  mem_env env;
  mem_sequence seq;

  
  // phases    
  ///////////////////// Build phase /////////////////////
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
  
   /////// creating the object using factory method 
    env = mem_env::type_id::create("env",this);  
    seq = mem_sequence::type_id::create("seq");  

  endfunction
  
//////////////////////// end of elboration phase /////////////////
  
  function void end_of_elaboration;
    print();
  endfunction
////////////////////////////// run phase //////////////
  task run_phase(uvn_phase  phase );
    
  // sequence start wiil call the body method of sequence class
    seq.start(env.agt.seqr);
    
  endtask
  
endclass