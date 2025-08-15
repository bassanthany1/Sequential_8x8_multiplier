

module mult_control_tb ;

// Inputs
reg clk;
reg reset_a;
reg start;
reg [1:0] count;

// Outputs
wire [1:0] input_sel;
wire [1:0] shift_sel;
wire [2:0] state_out;
wire done;
wire clk_ena;
wire sclr_n;

// Instantiate the Unit Under Test (UUT)
mult_control uut (
    .clk(clk),
    .reset_a(reset_a),
    .start(start),
    .count(count),
    .input_sel(input_sel),
    .shift_sel(shift_sel),
    .state_out(state_out),
    .done(done),
    .clk_ena(clk_ena),
    .sclr_n(sclr_n)
);

// Clock generation
always begin
    #5 clk = ~clk; // 100 MHz clock, period = 10ns
end

initial begin
    // Initialize Inputs
    clk = 0;
    reset_a = 0; // Active-low reset
    start = 0;
    count = 2'b00;

    // Apply reset
    #10;
    reset_a = 1; // Release reset

    // Test 1: Start the process
    #10;
    start = 1;
    #10;
    start = 0;

    // Test 2: Transition from IDLE to LSB state
    #10;
    count = 2'b00;
    
    // Test 3: Transition from LSB to MID state
    #20;
    count = 2'b01;
    
    // Test 4: Transition from MID to MSB state
    #20;
    count = 2'b10;
    
    // Test 5: Transition from MSB to CALC_DONE state
    #20;
    count = 2'b11;

    // Test 6: Check for CALC_DONE state
    #20;

    // Test 7: Assert start to move to ERR state
    #10;
    start = 1;
    #10;
    start = 0;

    // Test 8: Test reset while in ERR state
    #10;
    reset_a = 0; // Assert reset
    #10;
    reset_a = 1; // Release reset

    // End simulation
    #50;
    $stop;
end

endmodule

