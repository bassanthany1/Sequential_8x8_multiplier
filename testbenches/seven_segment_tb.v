
module seven_segment_tb;
    reg [2:0] inp;
    wire seg_a;
    wire seg_b;
    wire seg_c;
    wire seg_d;
    wire seg_e;
    wire seg_f;
    wire seg_g;

    seven_segment uut (
        .inp(inp),
        .seg_a(seg_a),
        .seg_b(seg_b),
        .seg_c(seg_c),
        .seg_d(seg_d),
        .seg_e(seg_e),
        .seg_f(seg_f),
        .seg_g(seg_g)
    );

    initial begin
        // Test case 1: inp = 000
        inp = 3'b000;
        #10;
        
        // Test case 2: inp = 001
        inp = 3'b001;
        #10;
        
        // Test case 3: inp = 010
        inp = 3'b010;
        #10;
        
        // Test case 4: inp = 011
        inp = 3'b011;
        #10;
        
        // Test case 5: Default case (E)
        inp = 3'b100;
        #10;

        $stop;
    end
endmodule
