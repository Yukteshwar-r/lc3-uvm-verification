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
class dmem_agent #(
     int MEM_ADDR_WIDTH = 16,
     int MEM_DATA_WIDTH = 16
     )
 extends uvmf_parameterized_agent #(
                    .CONFIG_T(dmem_configuration #(
                              .MEM_ADDR_WIDTH(MEM_ADDR_WIDTH),
                              .MEM_DATA_WIDTH(MEM_DATA_WIDTH)
                              )
),
                    .DRIVER_T(dmem_driver #(
                              .MEM_ADDR_WIDTH(MEM_ADDR_WIDTH),
                              .MEM_DATA_WIDTH(MEM_DATA_WIDTH)
                              )
),
                    .MONITOR_T(dmem_monitor #(
                               .MEM_ADDR_WIDTH(MEM_ADDR_WIDTH),
                               .MEM_DATA_WIDTH(MEM_DATA_WIDTH)
                               )
),
                    .COVERAGE_T(dmem_transaction_coverage #(
                                .MEM_ADDR_WIDTH(MEM_ADDR_WIDTH),
                                .MEM_DATA_WIDTH(MEM_DATA_WIDTH)
                                )
),
                    .TRANS_T(dmem_transaction #(
                             .MEM_ADDR_WIDTH(MEM_ADDR_WIDTH),
                             .MEM_DATA_WIDTH(MEM_DATA_WIDTH)
                             )
)
                    );

  `uvm_component_param_utils( dmem_agent #(
                              MEM_ADDR_WIDTH,
                              MEM_DATA_WIDTH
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

