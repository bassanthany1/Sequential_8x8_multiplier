

module tb_reg16;

// Inputs
reg clk;
reg sclr_n;
reg clk_ena;
reg [15:0] datain;

// Outputs
wire [15:0] reg_out;

// Instantiate the Unit Under Test (UUT)
reg16 uut (
    .clk(clk), 
    .sclr_n(sclr_n), 
    .clk_ena(clk_ena), 
    .datain(datain), 
    .reg_out(reg_out)
);

// Clock generation
always begin
    #5 clk = ~clk; // 100 MHz clock, period = 10ns
end

initial begin
    // Initialize Inputs
    clk = 0;
    sclr_n = 1;
    clk_ena = 0;
    datain = 16'h0000;

    // Apply reset (clk_ena = 1, sclr_n = 0)
    #10; clk_ena = 1; sclr_n = 0; // Assert reset
    #10; sclr_n = 1;              // Deassert reset
    
    // Test normal operation
    #10; datain = 16'hABCD;       // Load data
    
    // Test clk_ena low, should retain last value
    #10; clk_ena = 0; datain = 16'h1234; // This value should NOT be loaded
    
    // Re-enable clock and check new value
    #10; clk_ena = 1; datain = 16'h5678; // This value should be loaded
    
    // Hold for a few more clock cycles
    #50;

    // End simulation
    $stop;
end

endmodule

