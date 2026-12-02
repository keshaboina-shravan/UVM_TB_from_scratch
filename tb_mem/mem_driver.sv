class mem_driver extends uvm_driver;
  // register to factory 
  `uvm_component_utils(mem_driver) //factoryregistration
  
  mem_seq_item seq_item;
  virtual mem_intf intf;
//// driver has in built TLM port////////////////////// noo need to create a port we use inbuilt port 
// standard  construcetor 
  function new(string name ,uvm_component parent);
    super.new(name, parent);
  endfunction
  
  
  ///////////////////// Build phase /////////////////////
  function void build_phase(uvm_phase phase);
    super.build_phase(phase); 
     // settiong uvm conifg db 
     if(uvm_config_db#(virtual mem_intf)::get(this, "", "vif", intf))
      `uvm_info("DRV","inside build phase Got Intf from Config db",UVM_NONE)
else
  `uvm_info("DRV","inside build phase FAILED TO Got Intf from Config db",UVM_NONE)
//      ( uvm_config_db#(virtual mem_intf)::get(
//       this ,    // for where it is getting
//        "",      // form whom we are getting "*" means for all 
//        "vif",     // feild name or  pass key 
//       intf  ))    // value or the thing which we are getting 
//////////////////////////////////////////////////////////////////////////////////////////////
///////////// run phase of drv is started /////////////////////////
////////////////////////////// run phase //////////////
     task run_phase(uvm_phase  phase );
    mem_seq_item  seq_item;
    forever begin 
      seq_item_port.get_next_item(seq_item);
      // unpack the tx signals and send to intf
      //drive intf signals  
      seq_item_port.item_done();
    end 
    
    
  endtask
  
  
 
    
  endtask
        
    

  endfunction
  
  
  
endclass