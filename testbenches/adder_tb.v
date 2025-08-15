`timescale 1ns / 1ps

module adder_tb ;

    // Inputs
    reg [15:0] dataa;
    reg [15:0] datab;

    // Outputs
    wire [15:0] sum;

    // Instantiate the Unit Under Test (UUT)
    adder uut (
        .dataa(dataa), 
        .datab(datab), 
        .sum(sum)
    );

    // Initialize and apply test vectors
    initial begin
        // Test Case 1: Add 1 + 1
        dataa = 16'd1;
        datab = 16'd1;
        #1;
        if (sum != 16'd2) $display("Test 1 Failed: Expected 2, Got %d", sum);
        else $display("Test 1 Passed!");

        // Test Case 2: Add 15 + 10
        dataa = 16'd15;
        datab = 16'd10;
        #1;
        if (sum != 16'd25) $display("Test 2 Failed: Expected 25, Got %d", sum);
        else $display("Test 2 Passed!");

        // Test Case 3: Add 100 + 200
        dataa = 16'd100;
        datab = 16'd200;
        #1;
        if (sum != 16'd300) $display("Test 3 Failed: Expected 300, Got %d", sum);
        else $display("Test 3 Passed!");

        // Test Case 4: Add max values 65535 + 1
        dataa = 16'd65535;
        datab = 16'd1;
        #1;
        if (sum != 16'd0) $display("Test 4 Failed: Expected 0 (overflow), Got %d", sum);
        else $display("Test 4 Passed!");

        // Test Case 5: Add zero values
        dataa = 16'd0;
        datab = 16'd0;
        #1;
        if (sum != 16'd0) $display("Test 5 Failed: Expected 0, Got %d", sum);
        else $display("Test 5 Passed!");

        // Test Case 6: Random values
        dataa = 16'd12345;
        datab = 16'd54321;
        #1;
        if (sum != 16'd66666) $display("Test 6 Failed: Expected 66666, Got %d", sum);
        else $display("Test 6 Passed!");

        // Finish simulation
        #1 $finish;
    end

endmodule

