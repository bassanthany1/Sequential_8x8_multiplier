module reg16 (
    input clk,
    input sclr_n,
    input clk_ena,
    input [15:0] datain,
    output reg [15:0] reg_out
);
    // Initial block to set default value
  //  initial begin
    //    reg_out = 16'b0;
  //  end

    always @(posedge clk or negedge sclr_n) begin
        if (clk_ena) begin
            if (~sclr_n)
                reg_out <= 16'b0;
            else
                reg_out <= datain;
        end
    end
endmodule
