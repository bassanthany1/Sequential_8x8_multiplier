module mux4_tb;
    reg [3:0] a;
    reg [3:0] b;
    reg sel;
    wire [3:0] y;

    mux4 uut (
        .mux_in_a(a),
        .mux_in_b(b),
        .mux_sel(sel),
        .mux_out(y)
    );

    initial begin
        // Test case 1
        a = 4'b0000;
        b = 4'b1010;
        sel = 1'b0;
        #10;
        
        // Test case 2
        a = 4'b1000;
        b = 4'b1110;
        sel = 1'b1;
        #10;
        
        // Test case 3
        a = 4'b1001;
        b = 4'b0101;
        sel = 1'b0;
        #10;
        
        $stop;
    end
endmodule
