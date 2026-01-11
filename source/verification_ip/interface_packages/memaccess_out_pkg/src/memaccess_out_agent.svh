//----------------------------------------------------------------------
// Created with uvmf_gen version 2023.4_2
//----------------------------------------------------------------------
// pragma uvmf custom header begin
// pragma uvmf custom header end
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//
// DESCRIPTION: Protocol specific agent class definition
//
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//
class memaccess_out_agent #(
     int MEMOUT_WIDTH = 16,
     int MEM_DATA_WIDTH = 16,
     int MEM_ADDR_WIDTH = 16
     )
 extends uvmf_parameterized_agent #(
                    .CONFIG_T(memaccess_out_configuration #(
                              .MEMOUT_WIDTH(MEMOUT_WIDTH),
                              .MEM_DATA_WIDTH(MEM_DATA_WIDTH),
                              .MEM_ADDR_WIDTH(MEM_ADDR_WIDTH)
                              )
),
                    .DRIVER_T(memaccess_out_driver #(
                              .MEMOUT_WIDTH(MEMOUT_WIDTH),
                              .MEM_DATA_WIDTH(MEM_DATA_WIDTH),
                              .MEM_ADDR_WIDTH(MEM_ADDR_WIDTH)
                              )
),
                    .MONITOR_T(memaccess_out_monitor #(
                               .MEMOUT_WIDTH(MEMOUT_WIDTH),
                               .MEM_DATA_WIDTH(MEM_DATA_WIDTH),
                               .MEM_ADDR_WIDTH(MEM_ADDR_WIDTH)
                               )
),
                    .COVERAGE_T(memaccess_out_transaction_coverage #(
                                .MEMOUT_WIDTH(MEMOUT_WIDTH),
                                .MEM_DATA_WIDTH(MEM_DATA_WIDTH),
                                .MEM_ADDR_WIDTH(MEM_ADDR_WIDTH)
                                )
),
                    .TRANS_T(memaccess_out_transaction #(
                             .MEMOUT_WIDTH(MEMOUT_WIDTH),
                             .MEM_DATA_WIDTH(MEM_DATA_WIDTH),
                             .MEM_ADDR_WIDTH(MEM_ADDR_WIDTH)
                             )
)
                    );

  `uvm_component_param_utils( memaccess_out_agent #(
                              MEMOUT_WIDTH,
                              MEM_DATA_WIDTH,
                              MEM_ADDR_WIDTH
                              )
)

// pragma uvmf custom class_item_additional begin
// pragma uvmf custom class_item_additional end

// ****************************************************************************
// FUNCTION : new()
// This function is the standard SystemVerilog constructor.
//
  function new( string name = "", uvm_component parent = null );
    super.new( name, parent );
  endfunction

// ****************************************************************************
  // FUNCTION: build_phase
  virtual function void build_phase(uvm_phase phase);
// pragma uvmf custom build_phase_pre_super begin
// pragma uvmf custom build_phase_pre_super end
    super.build_phase(phase);
    if (configuration.active_passive == ACTIVE) begin
      // Place sequencer handle into configuration object
      // so that it may be retrieved from configuration 
      // rather than using uvm_config_db
      configuration.sequencer = this.sequencer;
    end
  endfunction
  
endclass

// pragma uvmf custom external begin
// pragma uvmf custom external end

