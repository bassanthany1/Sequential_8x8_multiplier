module multiplier8x8 (
     input [7:0] dataa, datab ,
     input start , reset_a , clk ,
     output done_flag , seg_a, seg_b, seg_c, seg_d, seg_e, seg_f, seg_g ,
     output [15:0] product8x8_out 
);
 wire [3:0] aout , bout ;
 wire [7:0] product ;
 wire [15:0] shift_out , sum  ;
 wire [2:0] state_out ;
 wire [1:0] shift , sel , count ;
wire sclr_n , clk_ena ;

   mux4 M0 (.mux_in_a(dataa[3:0]) , .mux_in_b(dataa[7:4]) , .mux_sel(sel[1]) , .mux_out(aout[3:0]) ) ; 
   mux4 M1 (.mux_in_a(datab[3:0]) , .mux_in_b(datab[7:4]) , .mux_sel(sel[0]) , .mux_out(bout[3:0]) ) ;
   mult4x4 mu (.dataa(aout[3:0]) , .datab(bout[3:0]) ,.product(product[7:0]) ) ;
   shifter s (.inp(product[7:0]) , .shift_cntrl(shift[1:0]) , .shift_out(shift_out[15:0]) ) ;
   adder a (.dataa(shift_out[15:0]) , .datab(product8x8_out[15:0]) , .sum(sum[15:0]) ) ;
   reg16 r (.clk(clk) , .sclr_n(sclr_n) , .clk_ena(clk_ena) , .datain(sum[15:0]) , .reg_out(product8x8_out[15:0]) );
   mult_control mc (.clk(clk) , .reset_a(reset_a) , .start(start) , .count(count[1:0]) , .input_sel(sel[1:0]) , .shift_sel(shift[1:0]) , .state_out(state_out[2:0]) , .done(done_flag) , .clk_ena(clk_ena) , .sclr_n(sclr_n) );
   counter c (.clk(clk) , .aclr_n(~start) , .count_out(count[1:0])); 
   seven_segment ss (.inp(state_out) , .seg_a(seg_a), .seg_b(seg_b), .seg_c(seg_c), .seg_d(seg_d), .seg_e(seg_e), .seg_f(seg_f) , .seg_g(seg_g) );
endmodule 
