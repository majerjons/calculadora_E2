/********************************************************************
                      Formateo
*********************************************************************/


module formateador ( 
        input clk, 
        input wire [15:0]a,
        input wire [1:0] cantidad,
        output reg [15:0]num_format
);

wire [15:0] num_format_out;

// 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
// tengo que flippear y debe quedar
// 12 13 14 15 8 9 10 11 4 5 6 7 0 1 2 3

assign num_format_out = a;

always@(posedge clk) begin  // Llena con ceros los números no usados
        if (cantidad == 2'b11)   num_format <= {num_format_out[3:0],
                       num_format_out[7:4],
                       num_format_out[11:8],
                       num_format_out[15:12]};


                else if  (cantidad == 2'b00) num_format <=  {num_format_out[3:0],
                       12'hFFF};
                else if (cantidad == 2'b01)  num_format <= {num_format_out[3:0],
                       num_format_out[7:4],
                       8'hFF};
                else if (cantidad == 2'b10)  num_format <= {num_format_out[3:0],
                       num_format_out[7:4],
                       num_format_out[11:8],
                       4'hF};
                else num_format <= 16'hFFFF;
end

endmodule

////
