//----------------------------------------------------------------------
// Created with uvmf_gen version 2023.4_2
//----------------------------------------------------------------------
// pragma uvmf custom header begin
// pragma uvmf custom header end
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//
// Description: This file contains the top level and utility sequences
//     used by test_top. It can be extended to create derivative top
//     level sequences.
//
//----------------------------------------------------------------------
//
//----------------------------------------------------------------------
//


typedef lc3_env_configuration  lc3_env_configuration_t;

class lc3_bench_sequence_base extends uvmf_sequence_base #(uvm_sequence_item);

  `uvm_object_utils( lc3_bench_sequence_base );

  // pragma uvmf custom sequences begin

// This example shows how to use the environment sequence base
// It can only be used on environments generated with UVMF_2022.3 and later.
// Environment sequences generated with UVMF_2022.1 and earlier do not have the required 
//    environment level virtual sequencer
// typedef lc3_env_sequence_base #(
//         .CONFIG_T(lc3_env_configuration_t)// 
//         )
//         lc3_env_sequence_base_t;
// rand lc3_env_sequence_base_t lc3_env_seq;



  // UVMF_CHANGE_ME : Instantiate, construct, and start sequences as needed to create stimulus scenarios.
  // Instantiate sequences here
  typedef imem_responder_sequence  imem_agent_responder_seq_t;
  imem_agent_responder_seq_t imem_agent_responder_seq;
  imem_control_coverage_responder_sequence imem_control_cov_responder_seq;
  imem_ld_ldi_lea_coverage_responder_sequence imem_ld_ldi_lea_cov_responder_seq;
  imem_ldr_coverage_responder_sequence imem_ldr_cov_responder_seq;
  typedef dmem_responder_sequence  dmem_agent_responder_seq_t;
  dmem_agent_responder_seq_t dmem_agent_responder_seq;
  // pragma uvmf custom sequences end

  // Sequencer handles for each active interface in the environment
  typedef imem_transaction  imem_agent_transaction_t;
  uvm_sequencer #(imem_agent_transaction_t)  imem_agent_sequencer; 
  typedef dmem_transaction  dmem_agent_transaction_t;
  uvm_sequencer #(dmem_agent_transaction_t)  dmem_agent_sequencer; 


  // Top level environment configuration handle
  lc3_env_configuration_t top_configuration;

  // Configuration handles to access interface BFM's
  fetch_in_configuration  fetch_environment_fetch_in_agent_config;
  fetch_out_configuration  fetch_environment_fetch_out_agent_config;
  decode_in_configuration  decode_environment_decode_in_agent_config;
  decode_out_configuration  decode_environment_decode_out_agent_config;
  execute_in_configuration  execute_environment_execute_in_agent_config;
  execute_out_configuration  execute_environment_execute_out_agent_config;
  writeback_in_configuration  writeback_environment_writeback_in_agent_config;
  writeback_out_configuration  writeback_environment_writeback_out_agent_config;
  memaccess_in_configuration  memaccess_environment_memaccess_in_agent_config;
  memaccess_out_configuration  memaccess_environment_memaccess_out_agent_config;
  control_in_configuration  control_environment_control_in_agent_config;
  control_out_configuration  control_environment_control_out_agent_config;
  imem_configuration  imem_agent_config;
  dmem_configuration  dmem_agent_config;

  // pragma uvmf custom class_item_additional begin
  // pragma uvmf custom class_item_additional end

  // ****************************************************************************
  function new( string name = "" );
    super.new( name );
    // Retrieve the configuration handles from the uvm_config_db

    // Retrieve top level configuration handle
    if ( !uvm_config_db#(lc3_env_configuration_t)::get(null,UVMF_CONFIGURATIONS, "TOP_ENV_CONFIG",top_configuration) ) begin
      `uvm_info("CFG", "*** FATAL *** uvm_config_db::get can not find TOP_ENV_CONFIG.  Are you using an older UVMF release than what was used to generate this bench?",UVM_NONE);
      `uvm_fatal("CFG", "uvm_config_db#(lc3_env_configuration_t)::get cannot find resource TOP_ENV_CONFIG");
    end

    // Retrieve config handles for all agents
    if( !uvm_config_db #( fetch_in_configuration )::get( null , UVMF_CONFIGURATIONS , fetch_environment_fetch_in_agent_BFM , fetch_environment_fetch_in_agent_config ) ) 
      `uvm_fatal("CFG" , "uvm_config_db #( fetch_in_configuration )::get cannot find resource fetch_environment_fetch_in_agent_BFM" )
    if( !uvm_config_db #( fetch_out_configuration )::get( null , UVMF_CONFIGURATIONS , fetch_environment_fetch_out_agent_BFM , fetch_environment_fetch_out_agent_config ) ) 
      `uvm_fatal("CFG" , "uvm_config_db #( fetch_out_configuration )::get cannot find resource fetch_environment_fetch_out_agent_BFM" )
    if( !uvm_config_db #( decode_in_configuration )::get( null , UVMF_CONFIGURATIONS , decode_environment_decode_in_agent_BFM , decode_environment_decode_in_agent_config ) ) 
      `uvm_fatal("CFG" , "uvm_config_db #( decode_in_configuration )::get cannot find resource decode_environment_decode_in_agent_BFM" )
    if( !uvm_config_db #( decode_out_configuration )::get( null , UVMF_CONFIGURATIONS , decode_environment_decode_out_agent_BFM , decode_environment_decode_out_agent_config ) ) 
      `uvm_fatal("CFG" , "uvm_config_db #( decode_out_configuration )::get cannot find resource decode_environment_decode_out_agent_BFM" )
    if( !uvm_config_db #( execute_in_configuration )::get( null , UVMF_CONFIGURATIONS , execute_environment_execute_in_agent_BFM , execute_environment_execute_in_agent_config ) ) 
      `uvm_fatal("CFG" , "uvm_config_db #( execute_in_configuration )::get cannot find resource execute_environment_execute_in_agent_BFM" )
    if( !uvm_config_db #( execute_out_configuration )::get( null , UVMF_CONFIGURATIONS , execute_environment_execute_out_agent_BFM , execute_environment_execute_out_agent_config ) ) 
      `uvm_fatal("CFG" , "uvm_config_db #( execute_out_configuration )::get cannot find resource execute_environment_execute_out_agent_BFM" )
    if( !uvm_config_db #( writeback_in_configuration )::get( null , UVMF_CONFIGURATIONS , writeback_environment_writeback_in_agent_BFM , writeback_environment_writeback_in_agent_config ) ) 
      `uvm_fatal("CFG" , "uvm_config_db #( writeback_in_configuration )::get cannot find resource writeback_environment_writeback_in_agent_BFM" )
    if( !uvm_config_db #( writeback_out_configuration )::get( null , UVMF_CONFIGURATIONS , writeback_environment_writeback_out_agent_BFM , writeback_environment_writeback_out_agent_config ) ) 
      `uvm_fatal("CFG" , "uvm_config_db #( writeback_out_configuration )::get cannot find resource writeback_environment_writeback_out_agent_BFM" )
    if( !uvm_config_db #( memaccess_in_configuration )::get( null , UVMF_CONFIGURATIONS , memaccess_environment_memaccess_in_agent_BFM , memaccess_environment_memaccess_in_agent_config ) ) 
      `uvm_fatal("CFG" , "uvm_config_db #( memaccess_in_configuration )::get cannot find resource memaccess_environment_memaccess_in_agent_BFM" )
    if( !uvm_config_db #( memaccess_out_configuration )::get( null , UVMF_CONFIGURATIONS , memaccess_environment_memaccess_out_agent_BFM , memaccess_environment_memaccess_out_agent_config ) ) 
      `uvm_fatal("CFG" , "uvm_config_db #( memaccess_out_configuration )::get cannot find resource memaccess_environment_memaccess_out_agent_BFM" )
    if( !uvm_config_db #( control_in_configuration )::get( null , UVMF_CONFIGURATIONS , control_environment_control_in_agent_BFM , control_environment_control_in_agent_config ) ) 
      `uvm_fatal("CFG" , "uvm_config_db #( control_in_configuration )::get cannot find resource control_environment_control_in_agent_BFM" )
    if( !uvm_config_db #( control_out_configuration )::get( null , UVMF_CONFIGURATIONS , control_environment_control_out_agent_BFM , control_environment_control_out_agent_config ) ) 
      `uvm_fatal("CFG" , "uvm_config_db #( control_out_configuration )::get cannot find resource control_environment_control_out_agent_BFM" )
    if( !uvm_config_db #( imem_configuration )::get( null , UVMF_CONFIGURATIONS , imem_agent_BFM , imem_agent_config ) ) 
      `uvm_fatal("CFG" , "uvm_config_db #( imem_configuration )::get cannot find resource imem_agent_BFM" )
    if( !uvm_config_db #( dmem_configuration )::get( null , UVMF_CONFIGURATIONS , dmem_agent_BFM , dmem_agent_config ) ) 
      `uvm_fatal("CFG" , "uvm_config_db #( dmem_configuration )::get cannot find resource dmem_agent_BFM" )

    // Assign the sequencer handles from the handles within agent configurations
    imem_agent_sequencer = imem_agent_config.get_sequencer();
    dmem_agent_sequencer = dmem_agent_config.get_sequencer();



    // pragma uvmf custom new begin
    // pragma uvmf custom new end

  endfunction

  // ****************************************************************************
  virtual task body();
    // pragma uvmf custom body begin

    // Construct sequences here

    // lc3_env_seq = lc3_env_sequence_base_t::type_id::create("lc3_env_seq");

    imem_agent_responder_seq  = imem_agent_responder_seq_t::type_id::create("imem_agent_responder_seq");
    imem_control_cov_responder_seq = imem_control_coverage_responder_sequence::type_id::create("imem_control_cov_responder_seq");
    imem_ld_ldi_lea_cov_responder_seq = imem_ld_ldi_lea_coverage_responder_sequence::type_id::create("imem_ld_ldi_lea_cov_responder_seq");
    imem_ldr_cov_responder_seq = imem_ldr_coverage_responder_sequence::type_id::create("imem_ldr_cov_responder_seq");
    dmem_agent_responder_seq  = dmem_agent_responder_seq_t::type_id::create("dmem_agent_responder_seq");
    fork
      fetch_environment_fetch_in_agent_config.wait_for_reset();
      fetch_environment_fetch_out_agent_config.wait_for_reset();
      decode_environment_decode_in_agent_config.wait_for_reset();
      decode_environment_decode_out_agent_config.wait_for_reset();
      execute_environment_execute_in_agent_config.wait_for_reset();
      execute_environment_execute_out_agent_config.wait_for_reset();
      writeback_environment_writeback_in_agent_config.wait_for_reset();
      writeback_environment_writeback_out_agent_config.wait_for_reset();
      memaccess_environment_memaccess_in_agent_config.wait_for_reset();
      memaccess_environment_memaccess_out_agent_config.wait_for_reset();
      control_environment_control_in_agent_config.wait_for_reset();
      control_environment_control_out_agent_config.wait_for_reset();
      imem_agent_config.wait_for_reset();
      dmem_agent_config.wait_for_reset();
    join
    // Start RESPONDER sequences here
    fork
      begin
        imem_agent_responder_seq.start(imem_agent_sequencer);
        imem_control_cov_responder_seq.start(imem_agent_sequencer);
        imem_ld_ldi_lea_cov_responder_seq.start(imem_agent_sequencer);
        imem_ldr_cov_responder_seq.start(imem_agent_sequencer);
      end
      dmem_agent_responder_seq.start(dmem_agent_sequencer);
    join_none
    // Start INITIATOR sequences here
    fork
    join

// lc3_env_seq.start(top_configuration.vsqr);

    // UVMF_CHANGE_ME : Extend the simulation XXX number of clocks after 
    // the last sequence to allow for the last sequence item to flow 
    // through the design.
    fork
      fetch_environment_fetch_in_agent_config.wait_for_num_clocks(10000);
      fetch_environment_fetch_out_agent_config.wait_for_num_clocks(10000);
      decode_environment_decode_in_agent_config.wait_for_num_clocks(10000);
      decode_environment_decode_out_agent_config.wait_for_num_clocks(10000);
      execute_environment_execute_in_agent_config.wait_for_num_clocks(10000);
      execute_environment_execute_out_agent_config.wait_for_num_clocks(10000);
      writeback_environment_writeback_in_agent_config.wait_for_num_clocks(10000);
      writeback_environment_writeback_out_agent_config.wait_for_num_clocks(10000);
      memaccess_environment_memaccess_in_agent_config.wait_for_num_clocks(10000);
      memaccess_environment_memaccess_out_agent_config.wait_for_num_clocks(10000);
      control_environment_control_in_agent_config.wait_for_num_clocks(10000);
      control_environment_control_out_agent_config.wait_for_num_clocks(10000);
      imem_agent_config.wait_for_num_clocks(10000);
      dmem_agent_config.wait_for_num_clocks(10000);
    join

    // pragma uvmf custom body end
  endtask

endclass

// Derived sequence classes for test-specific cycle counts

// ALU test - needs more cycles for ALU operations
class lc3_bench_sequence_alu extends lc3_bench_sequence_base;
  `uvm_object_utils(lc3_bench_sequence_alu)

  function new(string name = "lc3_bench_sequence_alu");
    super.new(name);
  endfunction

  virtual task body();
    super.body();

    // ALU test needs more cycles due to ALU operation complexity
    fork
      fetch_environment_fetch_in_agent_config.wait_for_num_clocks(80000);
      fetch_environment_fetch_out_agent_config.wait_for_num_clocks(80000);
      decode_environment_decode_in_agent_config.wait_for_num_clocks(80000);
      decode_environment_decode_out_agent_config.wait_for_num_clocks(80000);
      execute_environment_execute_in_agent_config.wait_for_num_clocks(80000);
      execute_environment_execute_out_agent_config.wait_for_num_clocks(80000);
      writeback_environment_writeback_in_agent_config.wait_for_num_clocks(80000);
      writeback_environment_writeback_out_agent_config.wait_for_num_clocks(80000);
      memaccess_environment_memaccess_in_agent_config.wait_for_num_clocks(80000);
      memaccess_environment_memaccess_out_agent_config.wait_for_num_clocks(80000);
      control_environment_control_in_agent_config.wait_for_num_clocks(80000);
      control_environment_control_out_agent_config.wait_for_num_clocks(80000);
      imem_agent_config.wait_for_num_clocks(80000);
      dmem_agent_config.wait_for_num_clocks(80000);
    join
  endtask
endclass

// Control test - moderate cycles for control flow
class lc3_bench_sequence_control extends lc3_bench_sequence_base;
  `uvm_object_utils(lc3_bench_sequence_control)

  function new(string name = "lc3_bench_sequence_control");
    super.new(name);
  endfunction

  virtual task body();
    super.body();

    // Control test needs moderate cycles for branch/jump testing
    fork
      fetch_environment_fetch_in_agent_config.wait_for_num_clocks(40000);
      fetch_environment_fetch_out_agent_config.wait_for_num_clocks(40000);
      decode_environment_decode_in_agent_config.wait_for_num_clocks(40000);
      decode_environment_decode_out_agent_config.wait_for_num_clocks(40000);
      execute_environment_execute_in_agent_config.wait_for_num_clocks(40000);
      execute_environment_execute_out_agent_config.wait_for_num_clocks(40000);
      writeback_environment_writeback_in_agent_config.wait_for_num_clocks(40000);
      writeback_environment_writeback_out_agent_config.wait_for_num_clocks(40000);
      memaccess_environment_memaccess_in_agent_config.wait_for_num_clocks(40000);
      memaccess_environment_memaccess_out_agent_config.wait_for_num_clocks(40000);
      control_environment_control_in_agent_config.wait_for_num_clocks(40000);
      control_environment_control_out_agent_config.wait_for_num_clocks(40000);
      imem_agent_config.wait_for_num_clocks(40000);
      dmem_agent_config.wait_for_num_clocks(40000);
    join
  endtask
endclass

// Memory test - moderate cycles for memory operations
class lc3_bench_sequence_mem extends lc3_bench_sequence_base;
  `uvm_object_utils(lc3_bench_sequence_mem)

  function new(string name = "lc3_bench_sequence_mem");
    super.new(name);
  endfunction

  virtual task body();
    super.body();

    // Memory test needs moderate cycles for memory access patterns
    fork
      fetch_environment_fetch_in_agent_config.wait_for_num_clocks(50000);
      fetch_environment_fetch_out_agent_config.wait_for_num_clocks(50000);
      decode_environment_decode_in_agent_config.wait_for_num_clocks(50000);
      decode_environment_decode_out_agent_config.wait_for_num_clocks(50000);
      execute_environment_execute_in_agent_config.wait_for_num_clocks(50000);
      execute_environment_execute_out_agent_config.wait_for_num_clocks(50000);
      writeback_environment_writeback_in_agent_config.wait_for_num_clocks(50000);
      writeback_environment_writeback_out_agent_config.wait_for_num_clocks(50000);
      memaccess_environment_memaccess_in_agent_config.wait_for_num_clocks(50000);
      memaccess_environment_memaccess_out_agent_config.wait_for_num_clocks(50000);
      control_environment_control_in_agent_config.wait_for_num_clocks(50000);
      control_environment_control_out_agent_config.wait_for_num_clocks(50000);
      imem_agent_config.wait_for_num_clocks(50000);
      dmem_agent_config.wait_for_num_clocks(50000);
    join
  endtask
endclass

// Misc test - fewer cycles as it focuses on edge cases
class lc3_bench_sequence_misc extends lc3_bench_sequence_base;
  `uvm_object_utils(lc3_bench_sequence_misc)

  function new(string name = "lc3_bench_sequence_misc");
    super.new(name);
  endfunction

  virtual task body();
    super.body();

    // Misc test needs fewer cycles as it focuses on specific edge cases
    fork
      fetch_environment_fetch_in_agent_config.wait_for_num_clocks(15000);
      fetch_environment_fetch_out_agent_config.wait_for_num_clocks(15000);
      decode_environment_decode_in_agent_config.wait_for_num_clocks(15000);
      decode_environment_decode_out_agent_config.wait_for_num_clocks(15000);
      execute_environment_execute_in_agent_config.wait_for_num_clocks(15000);
      execute_environment_execute_out_agent_config.wait_for_num_clocks(15000);
      writeback_environment_writeback_in_agent_config.wait_for_num_clocks(15000);
      writeback_environment_writeback_out_agent_config.wait_for_num_clocks(15000);
      memaccess_environment_memaccess_in_agent_config.wait_for_num_clocks(15000);
      memaccess_environment_memaccess_out_agent_config.wait_for_num_clocks(15000);
      control_environment_control_in_agent_config.wait_for_num_clocks(15000);
      control_environment_control_out_agent_config.wait_for_num_clocks(15000);
      imem_agent_config.wait_for_num_clocks(15000);
      dmem_agent_config.wait_for_num_clocks(15000);
    join
  endtask
endclass

// Coverage tests - higher cycles for better coverage
class lc3_bench_sequence_coverage extends lc3_bench_sequence_base;
  `uvm_object_utils(lc3_bench_sequence_coverage)

  function new(string name = "lc3_bench_sequence_coverage");
    super.new(name);
  endfunction

  virtual task body();
    super.body();

    // Coverage tests need higher cycles since they run sequence_runs * 1.5
    fork
      fetch_environment_fetch_in_agent_config.wait_for_num_clocks(20000);
      fetch_environment_fetch_out_agent_config.wait_for_num_clocks(20000);
      decode_environment_decode_in_agent_config.wait_for_num_clocks(20000);
      decode_environment_decode_out_agent_config.wait_for_num_clocks(20000);
      execute_environment_execute_in_agent_config.wait_for_num_clocks(20000);
      execute_environment_execute_out_agent_config.wait_for_num_clocks(20000);
      writeback_environment_writeback_in_agent_config.wait_for_num_clocks(20000);
      writeback_environment_writeback_out_agent_config.wait_for_num_clocks(20000);
      memaccess_environment_memaccess_in_agent_config.wait_for_num_clocks(20000);
      memaccess_environment_memaccess_out_agent_config.wait_for_num_clocks(20000);
      control_environment_control_in_agent_config.wait_for_num_clocks(20000);
      control_environment_control_out_agent_config.wait_for_num_clocks(20000);
      imem_agent_config.wait_for_num_clocks(20000);
      dmem_agent_config.wait_for_num_clocks(20000);
    join
  endtask
endclass

// pragma uvmf custom external begin
// pragma uvmf custom external end
