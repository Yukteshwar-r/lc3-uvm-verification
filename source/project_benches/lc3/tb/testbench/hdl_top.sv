//----------------------------------------------------------------------
// Created with uvmf_gen version 2023.4_2
//----------------------------------------------------------------------
// pragma uvmf custom header begin
// pragma uvmf custom header end
//----------------------------------------------------------------------
//----------------------------------------------------------------------                     
//               
// Description: This top level module instantiates all synthesizable
//    static content.  This and tb_top.sv are the two top level modules
//    of the simulation.  
//
//    This module instantiates the following:
//        DUT: The Design Under Test
//        Interfaces:  Signal bundles that contain signals connected to DUT
//        Driver BFM's: BFM's that actively drive interface signals
//        Monitor BFM's: BFM's that passively monitor interface signals
//
//----------------------------------------------------------------------

//----------------------------------------------------------------------
//

module hdl_top;

import lc3_parameters_pkg::*;
import uvmf_base_pkg_hdl::*;

  // pragma attribute hdl_top partition_module_xrtl                                            
// pragma uvmf custom clock_generator begin
  bit clk;
  // Instantiate a clk driver 
  // tbx clkgen
  initial begin
    clk = 0;
    #5ns;
    forever begin
      clk = ~clk;
      #5ns;
    end
  end
// pragma uvmf custom clock_generator end

// pragma uvmf custom reset_generator begin
  bit rst;
  // Instantiate a rst driver
  // tbx clkgen
  initial begin
    rst = 1; 
    #22ns;
    rst =  0; 
  end
// pragma uvmf custom reset_generator end

  // pragma uvmf custom module_item_additional begin
  // pragma uvmf custom module_item_additional end

   tri [15:0] pc;
   tri        instrmem_rd;
   tri [15:0] Instr_dout;
   tri [15:0] Data_addr;
   tri        complete_instr;
   tri        complete_data;
   tri [15:0] Data_din;
   tri [15:0] Data_dout;
   tri        Data_rd;

  // Instantiate the signal bundle, monitor bfm and driver bfm for each interface.
  // The signal bundle, _if, contains signals to be connected to the DUT.
  // The monitor, monitor_bfm, observes the bus, _if, and captures transactions.
  // The driver, driver_bfm, drives transactions onto the bus, _if.
  fetch_in_if  fetch_environment_fetch_in_agent_bus(
     // pragma uvmf custom fetch_environment_fetch_in_agent_bus_connections begin
      .clock(clk), 
      .reset(rst),
      .enable_updatePC(dut_inst.enable_updatePC), 
      .enable_fetch(dut_inst.enable_fetch), 
      .taddr(dut_inst.pcout), 
      .br_taken(dut_inst.br_taken)
     // pragma uvmf custom fetch_environment_fetch_in_agent_bus_connections end
     );
  fetch_out_if  fetch_environment_fetch_out_agent_bus(
     // pragma uvmf custom fetch_environment_fetch_out_agent_bus_connections begin
      .clock(clk), 
      .reset(rst),
      .npc(dut_inst.npc_out_fetch), 
      .pc(pc), 
      .instrmem_rd(dut_inst.instrmem_rd)
     // pragma uvmf custom fetch_environment_fetch_out_agent_bus_connections end
     );
  decode_in_if  decode_environment_decode_in_agent_bus(
     // pragma uvmf custom decode_environment_decode_in_agent_bus_connections begin
      .clock(clk), 
      .reset(rst),
      .enable_decode(dut_inst.enable_decode), 
      .Instr_dout(Instr_dout), 
      //.psr(dut_inst.psr),
      .npc_in(dut_inst.npc_out_fetch)
     // pragma uvmf custom decode_environment_decode_in_agent_bus_connections end
     );
  decode_out_if  decode_environment_decode_out_agent_bus(
     // pragma uvmf custom decode_environment_decode_out_agent_bus_connections begin
      .clock(clk), 
      .reset(rst),
      .IR(dut_inst.IR), 
      .npc_out(dut_inst.npc_out_dec), 
      .E_control(dut_inst.E_Control), 
      .W_control(dut_inst.W_Control), 
      .Mem_control(dut_inst.Mem_Control)
     // pragma uvmf custom decode_environment_decode_out_agent_bus_connections end
     );
  execute_in_if  execute_environment_execute_in_agent_bus(
     // pragma uvmf custom execute_environment_execute_in_agent_bus_connections begin
      .clock(clk), 
      .reset(rst),
      .E_control(dut_inst.E_Control), 
      .IR(dut_inst.IR), 
      .npc_in(dut_inst.npc_out_dec), 
      .bypass_alu_1(dut_inst.bypass_alu_1), 
      .bypass_alu_2(dut_inst.bypass_alu_2), 
      .bypass_mem_1(dut_inst.bypass_mem_1), 
      .bypass_mem_2(dut_inst.bypass_mem_2), 
      .VSR1(dut_inst.VSR1), 
      .VSR2(dut_inst.VSR2), 
      .W_Control_in(dut_inst.W_Control), 
      .Mem_Control_in(dut_inst.Mem_Control), 
      .enable_execute(dut_inst.enable_execute), 
      .Mem_Bypass_Val(dut_inst.memout)
     // pragma uvmf custom execute_environment_execute_in_agent_bus_connections end
     );
  execute_out_if  execute_environment_execute_out_agent_bus(
     // pragma uvmf custom execute_environment_execute_out_agent_bus_connections begin
      .clock(clk), 
      .reset(rst),
      .W_Control_out(dut_inst.W_Control_out), 
      .Mem_Control_out(dut_inst.Mem_Control_out), 
      .aluout(dut_inst.aluout), 
      .pcout(dut_inst.pcout), 
      .dr(dut_inst.dr), 
      .sr1(dut_inst.sr1), 
      .sr2(dut_inst.sr2), 
      .IR_Exec(dut_inst.IR_Exec), 
      .NZP(dut_inst.NZP), 
      .M_Data(dut_inst.M_Data)
     // pragma uvmf custom execute_environment_execute_out_agent_bus_connections end
     );
  writeback_in_if  writeback_environment_writeback_in_agent_bus(
     // pragma uvmf custom writeback_environment_writeback_in_agent_bus_connections begin
      .clock(clk), 
      .reset(rst),
      .enable_writeback(dut_inst.enable_writeback), 
      .aluout(dut_inst.aluout), 
      .memout(dut_inst.memout), 
      .sr1(dut_inst.sr1), 
      .sr2(dut_inst.sr2), 
      .dr(dut_inst.dr), 
      .npc(dut_inst.npc_out_dec), 
      .pcout(dut_inst.pcout), 
      .W_control(dut_inst.W_Control_out)
     // pragma uvmf custom writeback_environment_writeback_in_agent_bus_connections end
     );
  writeback_out_if  writeback_environment_writeback_out_agent_bus(
     // pragma uvmf custom writeback_environment_writeback_out_agent_bus_connections begin
      .clock(clk), 
      .reset(rst),
      .psr(dut_inst.psr), 
      .VSR1(dut_inst.VSR1), 
      .VSR2(dut_inst.VSR2)
     // pragma uvmf custom writeback_environment_writeback_out_agent_bus_connections end
     );
  memaccess_in_if  memaccess_environment_memaccess_in_agent_bus(
     // pragma uvmf custom memaccess_environment_memaccess_in_agent_bus_connections begin
      .clock(clk), 
      .reset(rst),
      .mem_state(dut_inst.mem_state), 
      .M_Control(dut_inst.Mem_Control_out), 
      .M_Data(dut_inst.M_Data), 
      .M_Addr(dut_inst.pcout), 
      .Data_dout(Data_dout)
     // pragma uvmf custom memaccess_environment_memaccess_in_agent_bus_connections end
     );
  memaccess_out_if  memaccess_environment_memaccess_out_agent_bus(
     // pragma uvmf custom memaccess_environment_memaccess_out_agent_bus_connections begin
      .clock(clk), 
      .reset(rst),
      .Data_addr(Data_addr), 
      .Data_rd(Data_rd), 
      .Data_din(Data_din), 
      .memout(dut_inst.memout)
     // pragma uvmf custom memaccess_environment_memaccess_out_agent_bus_connections end
     );
  control_in_if  control_environment_control_in_agent_bus(
     // pragma uvmf custom control_environment_control_in_agent_bus_connections begin
      .clock(clk), 
      .reset(rst),
      .complete_data(complete_data), 
      .complete_instr(complete_instr), 
      .IR(dut_inst.IR), 
      .NZP(dut_inst.NZP), 
      .psr(dut_inst.psr), 
      .IR_Exec(dut_inst.IR_Exec), 
      .IMem_dout(Instr_dout)
     // pragma uvmf custom control_environment_control_in_agent_bus_connections end
     );
  control_out_if  control_environment_control_out_agent_bus(
     // pragma uvmf custom control_environment_control_out_agent_bus_connections begin
      .clock(clk), 
      .reset(rst),
      .enable_updatePC(dut_inst.enable_updatePC), 
      .enable_fetch(dut_inst.enable_fetch), 
      .enable_decode(dut_inst.enable_decode), 
      .enable_execute(dut_inst.enable_execute), 
      .enable_writeback(dut_inst.enable_writeback), 
      .br_taken(dut_inst.br_taken), 
      .bypass_alu_1(dut_inst.bypass_alu_1), 
      .bypass_alu_2(dut_inst.bypass_alu_2),
      .bypass_mem_1(dut_inst.bypass_mem_1), 
      .bypass_mem_2(dut_inst.bypass_mem_2), 
      .mem_state(dut_inst.mem_state)
     // pragma uvmf custom control_environment_control_out_agent_bus_connections end
     );
  imem_if  imem_agent_bus(
     // pragma uvmf custom imem_agent_bus_connections begin
      .clk(clk), 
      .rst(rst),
      .PC(pc), 
      .instrmem_rd(instrmem_rd), 
      .Instr_dout(Instr_dout), 
      .complete_instr(complete_instr)
     // pragma uvmf custom imem_agent_bus_connections end
     );
  dmem_if  dmem_agent_bus(
     // pragma uvmf custom dmem_agent_bus_connections begin
      .clk(clk), 
      .rst(rst),
      .complete_data(complete_data), 
      .Data_dout(Data_dout), 
      .Data_din(Data_din), 
      .Data_rd(Data_rd), 
      .Data_addr(Data_addr)
     // pragma uvmf custom dmem_agent_bus_connections end 
     );
  fetch_in_monitor_bfm  fetch_environment_fetch_in_agent_mon_bfm(fetch_environment_fetch_in_agent_bus);
  fetch_out_monitor_bfm  fetch_environment_fetch_out_agent_mon_bfm(fetch_environment_fetch_out_agent_bus);
  decode_in_monitor_bfm  decode_environment_decode_in_agent_mon_bfm(decode_environment_decode_in_agent_bus);
  decode_out_monitor_bfm  decode_environment_decode_out_agent_mon_bfm(decode_environment_decode_out_agent_bus);
  execute_in_monitor_bfm  execute_environment_execute_in_agent_mon_bfm(execute_environment_execute_in_agent_bus);
  execute_out_monitor_bfm  execute_environment_execute_out_agent_mon_bfm(execute_environment_execute_out_agent_bus);
  writeback_in_monitor_bfm  writeback_environment_writeback_in_agent_mon_bfm(writeback_environment_writeback_in_agent_bus);
  writeback_out_monitor_bfm  writeback_environment_writeback_out_agent_mon_bfm(writeback_environment_writeback_out_agent_bus);
  memaccess_in_monitor_bfm  memaccess_environment_memaccess_in_agent_mon_bfm(memaccess_environment_memaccess_in_agent_bus);
  memaccess_out_monitor_bfm  memaccess_environment_memaccess_out_agent_mon_bfm(memaccess_environment_memaccess_out_agent_bus);
  control_in_monitor_bfm  control_environment_control_in_agent_mon_bfm(control_environment_control_in_agent_bus);
  control_out_monitor_bfm  control_environment_control_out_agent_mon_bfm(control_environment_control_out_agent_bus);
  imem_monitor_bfm  imem_agent_mon_bfm(imem_agent_bus);
  dmem_monitor_bfm  dmem_agent_mon_bfm(dmem_agent_bus);
  imem_driver_bfm  imem_agent_drv_bfm(imem_agent_bus);
  dmem_driver_bfm  dmem_agent_drv_bfm(dmem_agent_bus);

  // pragma uvmf custom dut_instantiation begin
  // UVMF_CHANGE_ME : Add DUT and connect to signals in _bus interfaces listed above
  // Instantiate your DUT here
  // These DUT's instantiated to show verilog and vhdl instantiation
  LC3 dut_inst (
      .clock(clk),
      .reset(rst),
      .pc(pc),                // Add a wire for PC if monitoring
      .instrmem_rd(instrmem_rd),       // Add a wire for instruction memory read if monitoring
      .Instr_dout(Instr_dout),   // to DUT: instruction fetch data in
      .Data_addr(Data_addr),         // Add a wire for data address if monitoring
      .complete_instr(complete_instr), // connect to instruction memory complete
      .complete_data(complete_data),  // connect to data memory complete
      .Data_din(Data_din),       // to DUT: data memory read value in
      .Data_dout(Data_dout),     // from DUT: data memory write value out
      .Data_rd(Data_rd)          // from DUT: data memory read enable out
  );
  // pragma uvmf custom dut_instantiation end

  initial begin      // tbx vif_binding_block 
    import uvm_pkg::uvm_config_db;
    // The monitor_bfm and driver_bfm for each interface is placed into the uvm_config_db.
    // They are placed into the uvm_config_db using the string names defined in the parameters package.
    // The string names are passed to the agent configurations by test_top through the top level configuration.
    // They are retrieved by the agents configuration class for use by the agent.
    uvm_config_db #( virtual fetch_in_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , fetch_environment_fetch_in_agent_BFM , fetch_environment_fetch_in_agent_mon_bfm ); 
    uvm_config_db #( virtual fetch_out_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , fetch_environment_fetch_out_agent_BFM , fetch_environment_fetch_out_agent_mon_bfm ); 
    uvm_config_db #( virtual decode_in_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , decode_environment_decode_in_agent_BFM , decode_environment_decode_in_agent_mon_bfm ); 
    uvm_config_db #( virtual decode_out_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , decode_environment_decode_out_agent_BFM , decode_environment_decode_out_agent_mon_bfm ); 
    uvm_config_db #( virtual execute_in_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , execute_environment_execute_in_agent_BFM , execute_environment_execute_in_agent_mon_bfm ); 
    uvm_config_db #( virtual execute_out_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , execute_environment_execute_out_agent_BFM , execute_environment_execute_out_agent_mon_bfm ); 
    uvm_config_db #( virtual writeback_in_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , writeback_environment_writeback_in_agent_BFM , writeback_environment_writeback_in_agent_mon_bfm ); 
    uvm_config_db #( virtual writeback_out_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , writeback_environment_writeback_out_agent_BFM , writeback_environment_writeback_out_agent_mon_bfm ); 
    uvm_config_db #( virtual memaccess_in_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , memaccess_environment_memaccess_in_agent_BFM , memaccess_environment_memaccess_in_agent_mon_bfm ); 
    uvm_config_db #( virtual memaccess_out_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , memaccess_environment_memaccess_out_agent_BFM , memaccess_environment_memaccess_out_agent_mon_bfm ); 
    uvm_config_db #( virtual control_in_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , control_environment_control_in_agent_BFM , control_environment_control_in_agent_mon_bfm ); 
    uvm_config_db #( virtual control_out_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , control_environment_control_out_agent_BFM , control_environment_control_out_agent_mon_bfm ); 
    uvm_config_db #( virtual imem_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , imem_agent_BFM , imem_agent_mon_bfm ); 
    uvm_config_db #( virtual dmem_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , dmem_agent_BFM , dmem_agent_mon_bfm ); 
    uvm_config_db #( virtual imem_driver_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , imem_agent_BFM , imem_agent_drv_bfm  );
    uvm_config_db #( virtual dmem_driver_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , dmem_agent_BFM , dmem_agent_drv_bfm  );
  end

endmodule

// pragma uvmf custom external begin
// pragma uvmf custom external end
