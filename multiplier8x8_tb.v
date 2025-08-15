module multiplier8x8_tb;

  reg [7:0] dataa;
  reg [7:0] datab;
  reg start;
  reg reset_a;
  reg clk;
  wire done_flag;
  wire seg_a, seg_b, seg_c, seg_d, seg_e, seg_f, seg_g;
  wire [15:0] product8x8_out;

  // Instantiate the multiplier8x8 module
  multiplier8x8 uut (
    .dataa(dataa),
    .datab(datab),
    .start(start),
    .reset_a(reset_a),
    .clk(clk),
    .done_flag(done_flag),
    .seg_a(seg_a),
    .seg_b(seg_b),
    .seg_c(seg_c),
    .seg_d(seg_d),
    .seg_e(seg_e),
    .seg_f(seg_f),
    .seg_g(seg_g),
    .product8x8_out(product8x8_out)
  );

  // Clock generation
  always #5 clk = ~clk;

  initial begin
    // Initialize inputs
    dataa = 0;
    datab = 0;
    start = 0;
    reset_a = 0;
    clk = 0;

    // Apply reset
    reset_a = 1;
    #10;
    reset_a = 0;
    #10;
    reset_a = 1;

    // Test case 1: Multiply 8'b00001111 by 8'b00000011
    dataa = 8'b00001111; // 15 in decimal
    datab = 8'b00000011; // 3 in decimal
    #10;
    start = 1;
    #10;
    start = 0;

    // Wait for the multiplication to complete
    wait (done_flag == 1);
    $display("Product: %d", product8x8_out);
    #10;

    // Test case 2: Multiply 8'b10101010 by 8'b11001100
    dataa = 8'b10101010; // 170 in decimal
    datab = 8'b11001100; // 204 in decimal
    #10;
    start = 1;
    #10;
    start = 0;

    // Wait for the multiplication to complete
    wait (done_flag == 1);
    $display("Product: %d", product8x8_out);
    #20;

    // Additional test cases can be added here

    // End simulation
    #10;
    $stop;
  end

endmodule

