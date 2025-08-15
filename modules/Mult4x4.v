module mult4x4 #(parameter WIDTH=4 )(
    input [WIDTH-1:0] dataa, datab ,
    output [2*WIDTH-1:0] product
);
    assign product = dataa * datab;
endmodule 
