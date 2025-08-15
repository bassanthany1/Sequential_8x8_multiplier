module mult4x4_tb ;
    reg [3:0] dataa;
    reg [3:0] datab;
    wire [7:0] product;

    mult4x4 uut (
        .dataa(dataa),
        .datab(datab),
        .product(product)
    );

    initial begin
        // Test case 1
        dataa = 4'h3;
        datab = 4'h2;
        #10;
        
        // Test case 2
        dataa = 4'b1010;
        datab = 4'b1010;
        #10;
        
        // Test case 3
        dataa = 4'h0;
        datab = 4'h1;
        #10;
        
        $stop;
    end
endmodule
