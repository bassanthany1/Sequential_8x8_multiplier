module counter_tb ;
reg clk , aclr_n ;
wire [1:0] count_out ;
counter uut ( .clk(clk) , .aclr_n(aclr_n) , .count_out(count_out) );
always begin 
#5 clk=~clk ; 
end 
initial begin 
clk = 0 ;
aclr_n = 0 ;
#10 
aclr_n = 1 ;
#10 
aclr_n = 1 ; 
#10 
aclr_n = 1 ;
#10 
aclr_n = 1 ; 
#100 $finish ;
end
endmodule 
