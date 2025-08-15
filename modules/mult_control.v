module mult_control (
   input clk , reset_a , start ,
   input [1:0] count ,
   output reg [1:0] input_sel , shift_sel ,
   output reg [2:0] state_out ,
   output reg done , clk_ena , sclr_n    
);
  parameter IDLE = 3'b000;
  parameter LSB  = 3'b001;
  parameter MID  = 3'b010;
  parameter MSB  = 3'b011;
  parameter CALC_DONE = 3'b100;
  parameter ERR = 3'b101;

  reg [2:0] state, next_state;

  always @(posedge clk , negedge reset_a ) begin 
     if(~reset_a) state <= IDLE ;
     else state <= next_state ; 
//state_out <= state ; 
  end 
  always @(*) begin 
     case (state)
        IDLE: begin
         state_out = 000 ;
           if(start) begin
              next_state = LSB ;
              input_sel = 2'bxx ;
              shift_sel = 2'bxx ;
              done = 0 ;
              clk_ena=1 ;
              sclr_n = 0;
           end 
           else begin
              next_state = IDLE ;
              input_sel = 2'bxx ;
              shift_sel = 2'bxx ;
              done = 0 ;
              clk_ena=0 ;
              sclr_n = 1; 
           end   
        end 
        LSB: begin
         state_out = 001 ;
           if(start==0 && count==2'b00) begin
              next_state = MID ;
              input_sel = 2'b00 ;
              shift_sel = 2'b00 ;
              done = 0 ;
              clk_ena=1 ;
              sclr_n = 1;
           end 
           else begin
              next_state = ERR ;
              input_sel = 2'bxx ;
              shift_sel = 2'bxx ;
              done = 0 ;
              clk_ena=0 ;
              sclr_n = 1; 
           end   
        end
        MID: begin
         state_out = 010 ;
           if(start==0 && count == 2'b01) begin
              next_state = MID ;
              input_sel = 2'b01 ;
              shift_sel = 2'b01 ;
              done = 0 ;
              clk_ena=1 ;
              sclr_n = 1;
           end 
           else if(start==0 && count==2'b10) begin
              next_state = MSB ;
              input_sel = 2'b10 ;
              shift_sel = 2'b01 ;
              done = 0 ;
              clk_ena=1 ;
              sclr_n = 1; 
           end 
           else begin
              next_state = ERR ;
              input_sel = 2'bxx ;
              shift_sel = 2'bxx ;
              done = 0 ;
              clk_ena=0 ;
              sclr_n = 1; 
           end    
        end
        MSB: begin
         state_out = 011 ; 
           if(start==0 && count==2'b11) begin
              next_state = CALC_DONE ;
              input_sel = 2'b11 ;
              shift_sel = 2'b10 ;
              done = 0 ;
              clk_ena=1 ;
              sclr_n = 1;
           end 
           else begin
              next_state = ERR ;
              input_sel = 2'bxx ;
              shift_sel = 2'bxx ;
              done = 0 ;
              clk_ena=0 ;
              sclr_n = 1; 
           end   
        end
        CALC_DONE: begin
         state_out = 100 ;
           if(start) begin
              next_state = ERR ;
              input_sel = 2'bxx ;
              shift_sel = 2'bxx ;
              done = 0 ;
              clk_ena=0 ;
              sclr_n = 1;
           end 
           else begin
              next_state = IDLE ;
              input_sel = 2'bxx ;
              shift_sel = 2'bxx ;
              done = 1 ;
              clk_ena=0;
              sclr_n = 1; 
           end   
        end
        ERR: begin
         state_out = 101 ;
           if(start) begin
              next_state = LSB ;
              input_sel = 2'bxx ;
              shift_sel = 2'bxx ;
              done = 0 ;
              clk_ena=1 ;
              sclr_n = 0;
           end 
           else begin
              next_state = ERR ;
              input_sel = 2'bxx ;
              shift_sel = 2'bxx ;
              done = 0 ;
              clk_ena=0 ;
              sclr_n = 1; 
           end   
        end 
        default : next_state = ERR ;
     endcase 
  end 
endmodule 
