# UVM_TB_from_scratch
Here i build a uvm test bench from scratch
today 02 -12 -2026 when i ran this code in eda play ground i got this log  
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Warning-[IPDASP] Identifier in ANSI port declaration
design.sv, 35
  Redeclaration of ANSI ports not allowed for 'rdata', this will be an error 
  in a future release

Parsing design file 'testbench.sv'
Parsing included file '/apps/vcsmx/vcs/X-2025.06-SP1//etc/uvm-1.2/src/uvm_macros.svh'.
Back to file 'testbench.sv'.

Note-[SV-LCM-PPWI] Package previously wildcard imported
testbench.sv, 8
$unit
  Package 'uvm_pkg' already wildcard imported. 
  Ignoring uvm_pkg::*
  See the SystemVerilog LRM(1800-2005), section 19.2.1.

Parsing included file 'interface.sv'.
Back to file 'testbench.sv'.
Parsing included file 'mem_test.sv'.
Parsing included file 'mem_env.sv'.
Parsing included file 'mem_agent.sv'.
Parsing included file 'mem_seq_item.sv'.
Back to file 'mem_agent.sv'.
Parsing included file 'mem_driver.sv'.
Back to file 'mem_agent.sv'.
Parsing included file 'mem_sequencer.sv'.
Back to file 'mem_agent.sv'.
Parsing included file 'mem_monitor.sv'.
Back to file 'mem_agent.sv'.
Back to file 'mem_env.sv'.
Parsing included file 'mem_scoreboard.sv'.
Back to file 'mem_env.sv'.
Back to file 'mem_test.sv'.
Back to file 'testbench.sv'.
Top Level Modules:
       tb
TimeScale is 1 ns / 1 ns
Starting vcs inline pass...
6 modules and 0 UDP read.
recompiling package vcs_paramclassrepository
recompiling package _vcs_DPI_package
recompiling package uvm_pkg
recompiling module memory
recompiling module mem_intf
recompiling module tb
All of 6 modules done
rm -f _cuarc*.so _csrc*.so pre_vcsobj_*.so share_vcsobj_*.so
/bin/sh: line 1: cmp: command not found
g++ -w  -pipe -fPIC -DVCS -O -I/apps/vcsmx/vcs/X-2025.06-SP1/include     -c /apps/vcsmx/vcs/X-2025.06-SP1//etc/uvm-1.2/src/dpi/uvm_dpi.cc
gcc  -w  -pipe -fPIC -DVCS -O -I/apps/vcsmx/vcs/X-2025.06-SP1/include    -fPIC -c -o uM9F1_0x2aB.o uM9F1_0x2aB.c
if [ -x ../simv ]; then chmod a-x ../simv; fi
g++  -o ../simv      -rdynamic  -Wl,-rpath='$ORIGIN'/simv.daidir -Wl,-rpath=./simv.daidir -Wl,-rpath=/apps/vcsmx/vcs/X-2025.06-SP1/linux64/lib -L/apps/vcsmx/vcs/X-2025.06-SP1/linux64/lib  -Wl,-rpath-link=./  uvm_dpi.o   objs/amcQw_d.o  _360_archive_1.so  SIM_l.o   uM9F1_0x2aB.o   rmapats_mop.o rmapats.o rmar.o rmar_nd.o  rmar_llvm_0_1.o rmar_llvm_0_0.o            -lvirsim -lerrorinf -lsnpsmalloc -lvfs      -lvcsnew -ldistsimclient -lsimprofile -luclinative /apps/vcsmx/vcs/X-2025.06-SP1/linux64/lib/vcs_tls.o   -Wl,-whole-archive  -lvcsucli    -Wl,-no-whole-archive      ./../simv.daidir/vc_hdrs.o    /apps/vcsmx/vcs/X-2025.06-SP1/linux64/lib/vcs_save_restore_new.o -ldl  -lc -lm -lpthread -ldl 
../simv up to date
CPU time: 14.822 seconds to compile + .820 seconds to elab + 1.720 seconds to link
Chronologic VCS simulator copyright 1991-2025
Contains Synopsys proprietary information.
Compiler version X-2025.06-SP1_Full64; Runtime version X-2025.06-SP1_Full64;  Dec  2 03:40 2026
UVM_INFO /apps/vcsmx/vcs/X-2025.06-SP1//etc/uvm-1.2/src/base/uvm_root.svh(407) @ 0: reporter [UVM/RELNOTES] 
----------------------------------------------------------------
UVM-1.2.Synopsys
(C) 2007-2014 Mentor Graphics Corporation
(C) 2007-2014 Cadence Design Systems, Inc.
(C) 2006-2014 Synopsys, Inc.
(C) 2011-2013 Cypress Semiconductor Corp.
(C) 2013-2014 NVIDIA Corporation
----------------------------------------------------------------

  ***********       IMPORTANT RELEASE NOTES         ************

  You are using a version of the UVM library that has been compiled
  with `UVM_NO_DEPRECATED undefined.
  See http://www.eda.org/svdb/view.php?id=3313 for more details.

  You are using a version of the UVM library that has been compiled
  with `UVM_OBJECT_DO_NOT_NEED_CONSTRUCTOR undefined.
  See http://www.eda.org/svdb/view.php?id=3770 for more details.

      (Specify +UVM_NO_RELNOTES to turn off this notice)

UVM_INFO @ 0: reporter [RNTST] Running test mem_test...
UVM_INFO mem_driver.sv(19) @ 0: uvm_test_top.env.agt.drv [DRV] inside build phase Got Intf from Config db
UVM_INFO mem_monitor.sv(22) @ 0: uvm_test_top.env.agt.mon [MON] inside build phase Got Intf from Config db
UVM_INFO /apps/vcsmx/vcs/X-2025.06-SP1//etc/uvm-1.2/src/base/uvm_report_server.svh(904) @ 0: reporter [UVM/REPORT/SERVER] 
--- UVM Report Summary ---

** Report counts by severity
UVM_INFO :    4
UVM_WARNING :    0
UVM_ERROR :    0
UVM_FATAL :    0
** Report counts by id
[DRV]     1
[MON]     1
[RNTST]     1
[UVM/RELNOTES]     1

$finish called from file "/apps/vcsmx/vcs/X-2025.06-SP1//etc/uvm-1.2/src/base/uvm_root.svh", line 532.
$finish at simulation time                    0
           V C S   S i m u l a t i o n   R e p o r t 
Time: 0 ns
CPU Time:      0.580 seconds;       Data structure size:   0.2Mb
Wed Dec  2 03:40:12 2026
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////          I COMPLETED THE BUILD PHASE AND CONNECT PHASE OF MY UVM TESTBENCH                       ///////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
 now i added end of elobration phase where i can print my uvm topology with the function and [print ] method 



 UVM_INFO @ 0: reporter [RNTST] Running test mem_test...
UVM_INFO mem_driver.sv(19) @ 0: uvm_test_top.env.agt.drv [DRV] inside build phase Got Intf from Config db
UVM_INFO mem_monitor.sv(22) @ 0: uvm_test_top.env.agt.mon [MON] inside build phase Got Intf from Config db
--------------------------------------------------------------
Name                       Type                    Size  Value
--------------------------------------------------------------
uvm_test_top               mem_test                -     @341 
  env                      mem_env                 -     @354 
    agt                    mem_agent               -     @363 
      drv                  mem_driver              -     @382 
        rsp_port           uvm_analysis_port       -     @401 
        seq_item_port      uvm_seq_item_pull_port  -     @391 
      mon                  mem_monitor             -     @411 
        mon_ap             uvm_analysis_port       -     @560 
      seqr                 mem_sequencer           -     @420 
        rsp_export         uvm_analysis_export     -     @429 
        seq_item_export    uvm_seq_item_pull_imp   -     @547 
        arbitration_queue  array                   0     -    
        lock_queue         array                   0     -    
        num_last_reqs      integral                32    'd1  
        num_last_rsps      integral                32    'd1  
    scb                    mem_scoreboard          -     @372 
      scb_aip              uvm_analysis_imp        -     @578 
--------------------------------------------------------------
UVM_INFO /apps/vcsmx/vcs/X-2025.06-SP1//etc/uvm-1.2/src/base/uvm_report_server.svh(904) @ 0: reporter [UVM/REPORT/SERVER] 
--- UVM Report Summary ---
///////////////////////
////////////////////////////////
/////////////////////////////////////////
////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////  NOW  START OF SIMULATION PHASE  FOR THIS TB IM NOT USING THIS PHASE THIS CAN BE OTIPONAL ////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//                                                                                                                                       //
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////// NOW I AS BUID PHASE OF UVM TB IS COMPLETED I NOW START WRITING "RUN PHASE "///////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////